import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/food/presentation/log_factory.dart';
import 'package:fuelcrew/features/today/data/today_repository.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:fuelcrew/services/local_db.dart';
import 'package:fuelcrew/services/sync_queue.dart';

/// Stands in for Supabase: rows keyed like the real upsert conflict targets.
final class _FakeServer implements SyncUploader {
  final logs = <String, Map<String, Object?>>{}; // by client_id
  final water = <String, int>{}; // by user_id|log_date
  int logUploads = 0;
  bool offline = false;
  Completer<void>? hold; // pause a water upload mid-flight
  Completer<void>? holdLogs; // pause a food-log upload mid-flight

  @override
  Future<void> upsertFoodLogs(List<Map<String, Object?>> rows) async {
    if (offline) {
      throw Exception('SocketException: network unreachable');
    }
    logUploads++;
    await holdLogs?.future;
    for (final row in rows) {
      logs[row['client_id']! as String] = row;
    }
  }

  @override
  Future<void> deleteFoodLogs(List<String> clientIds) async {
    if (offline) {
      throw Exception('SocketException: network unreachable');
    }
    clientIds.forEach(logs.remove);
  }

  @override
  Future<void> upsertWater(List<Map<String, Object?>> rows) async {
    if (offline) {
      throw Exception('SocketException: network unreachable');
    }
    await hold?.future;
    for (final row in rows) {
      water['${row['user_id']}|${row['log_date']}'] = row['glasses']! as int;
    }
  }

  @override
  Future<List<Map<String, Object?>>> fetchFoodLogs(
    String userId,
    String since,
  ) async {
    if (offline) {
      throw Exception('SocketException: network unreachable');
    }
    return [
      for (final row in logs.values)
        if (row['user_id'] == userId &&
            (row['log_date']! as String).compareTo(since) >= 0)
          row,
    ];
  }

  @override
  Future<List<Map<String, Object?>>> fetchWater(
    String userId,
    String since,
  ) async => [
    for (final MapEntry(:key, :value) in water.entries)
      if (key.split('|') case [final user, final date]
          when user == userId && date.compareTo(since) >= 0)
        {'log_date': date, 'glasses': value},
  ];
}

FoodLog _log(
  String clientId, {
  String label = 'Paneer bhurji',
  DateTime? date,
  double kcal = 390,
  MealType meal = MealType.lunch,
}) => FoodLog(
  id: clientId,
  clientId: clientId,
  logDate: date ?? DateTime(2026, 12, 4),
  meal: meal,
  label: label,
  servingLabel: '150 g',
  grams: 150,
  kcal: kcal,
  proteinG: 21,
  carbsG: 7.5,
  fatG: 30,
  source: 'search',
  foodId: 'food-1',
);

void main() {
  late LocalDb db;
  late _FakeServer server;
  late SyncQueue queue;
  late LocalTodayRepository repo;
  String? uid = 'user-a';

  setUp(() {
    uid = 'user-a';
    db = LocalDb(NativeDatabase.memory());
    server = _FakeServer();
    queue = SyncQueue(db: db, uploader: server, currentUserId: () => uid);
    repo = LocalTodayRepository(db: db, sync: queue, currentUserId: () => uid);
  });

  tearDown(() async {
    queue.dispose();
    await db.close();
  });

  Future<int> pendingLogs() async => (await (db.select(
    db.localFoodLogs,
  )..where((t) => t.synced.equals(false))).get()).length;

  test(
    'a log shows in Today straight away and then reaches the server',
    () async {
      final day = DateTime(2026, 12, 4);
      final days = repo.watchDay(day);
      final updates = <TodayData>[];
      final sub = days.listen(updates.add);
      addTearDown(sub.cancel);
      await pumpEventQueue();

      expect(await repo.addLogs([_log('c1')]), isA<Success<Unit>>());
      await pumpEventQueue();

      expect(updates.last.logs.single.label, 'Paneer bhurji');
      expect(updates.last.logs.single.foodId, 'food-1');
      expect(server.logs.keys, ['c1']);
      expect(server.logs['c1']!['user_id'], 'user-a');
      expect(server.logs['c1']!['log_date'], '2026-12-04');
      expect(await pendingLogs(), 0);
    },
  );

  test(
    'offline writes stay queued and upload once the network is back',
    () async {
      server.offline = true;
      await repo.addLogs([_log('c1'), _log('c2', label: 'Roti')]);
      await pumpEventQueue();

      expect(server.logs, isEmpty);
      expect(await pendingLogs(), 2);
      expect(queue.waitingToRetry, isTrue);

      server.offline = false;
      await queue.flush();

      expect(server.logs.keys.toSet(), {'c1', 'c2'});
      expect(await pendingLogs(), 0);
      expect(queue.waitingToRetry, isFalse);
    },
  );

  test('retries and repeated client_ids never duplicate a log', () async {
    await repo.addLogs([_log('c1')]);
    await repo.addLogs([
      _log('c1'),
    ]); // e.g. a double tap re-sending the same log
    await queue.flush();
    await queue.flush();
    await pumpEventQueue();

    expect(server.logs.length, 1);
    expect(await db.select(db.localFoodLogs).get(), hasLength(1));
    expect(server.logUploads, 1); // nothing pending after the first upload
  });

  test('editing a log updates it here and on the server as one row', () async {
    await repo.addLogs([_log('c1')]);
    await pumpEventQueue();

    final edited = _log('c1', label: 'Paneer bhurji (fixed)', kcal: 420);
    expect(await repo.updateLog(edited), isA<Success<Unit>>());
    await pumpEventQueue();

    final day = await repo.watchDay(DateTime(2026, 12, 4)).first;
    expect(day.logs.single.label, 'Paneer bhurji (fixed)');
    expect(day.logs.single.kcal, 420);
    expect(server.logs.length, 1);
    expect(server.logs['c1']!['label'], 'Paneer bhurji (fixed)');
    expect(server.logs['c1']!['kcal'], 420);
    expect(await pendingLogs(), 0);
  });

  test('deleting a log removes it here and on the server', () async {
    final day = DateTime(2026, 12, 4);
    await repo.addLogs([_log('c1'), _log('c2', label: 'Roti')]);
    await pumpEventQueue();
    final target = (await repo.watchDay(day).first).logs.firstWhere(
      (l) => l.clientId == 'c1',
    );

    expect(await repo.deleteLog(target), isA<Success<Unit>>());
    await pumpEventQueue();

    final after = await repo.watchDay(day).first;
    expect(after.logs.map((l) => l.clientId), ['c2']);
    expect(server.logs.keys, ['c2']);
    expect(await db.select(db.pendingLogDeletes).get(), isEmpty);
  });

  test(
    'an offline delete syncs later and a pull cannot bring the row back',
    () async {
      final day = DateTime(2026, 12, 4);
      final now = DateTime(2026, 12, 4, 12);
      await repo.addLogs([_log('c1')]);
      await pumpEventQueue();
      final log = (await repo.watchDay(day).first).logs.single;

      server.offline = true;
      expect(await repo.deleteLog(log), isA<Success<Unit>>());
      await pumpEventQueue();
      expect(await db.select(db.pendingLogDeletes).get(), hasLength(1));
      expect((await repo.watchDay(day).first).logs, isEmpty);

      // Back online: the server still has c1 until the delete uploads.
      server.offline = false;
      await queue.pull(now: now);
      expect((await repo.watchDay(day).first).logs, isEmpty);
      expect(await db.select(db.localFoodLogs).get(), isEmpty);

      await queue.flush();
      expect(server.logs, isEmpty);
      expect(await db.select(db.pendingLogDeletes).get(), isEmpty);
      await queue.pull(now: now);
      expect((await repo.watchDay(day).first).logs, isEmpty);
    },
  );

  test('an edit made during an upload stays pending and goes up next', () async {
    server.holdLogs = Completer();
    await repo.addLogs([_log('c1')]);
    await pumpEventQueue(); // the first upload is now held mid-flight
    expect(server.logUploads, 1);

    await repo.updateLog(_log('c1', label: 'Paneer bhurji 2', kcal: 430));
    server.holdLogs!.complete();
    server.holdLogs = null;
    await pumpEventQueue();
    await queue.flush();

    final local = await db.select(db.localFoodLogs).getSingle();
    expect(local.synced, isTrue);
    expect(local.label, 'Paneer bhurji 2');
    expect(server.logs['c1']!['label'], 'Paneer bhurji 2');
    expect(server.logs['c1']!['kcal'], 430);
    expect(server.logUploads, 2);
  });

  test('a water tap during an upload is not lost', () async {
    final day = DateTime(2026, 12, 4);
    server.hold = Completer();
    await repo.setWater(day, 5); // flush starts, upload of 5 is held
    await pumpEventQueue();
    await repo.setWater(day, 6); // lands mid-upload
    server.hold!.complete();
    server.hold = null;
    await pumpEventQueue();
    await queue.flush();

    expect(server.water['user-a|2026-12-04'], 6);
    final row = await db.select(db.localWaterLogs).getSingle();
    expect(row.glasses, 6);
    expect(row.synced, isTrue);
  });

  test("another user's pending rows are never uploaded", () async {
    server.offline = true;
    await repo.addLogs([_log('a-log')]);
    await pumpEventQueue();

    uid = 'user-b';
    server.offline = false;
    await queue.flush();
    expect(server.logs, isEmpty);
    final seenByB = await repo.watchDay(DateTime(2026, 12, 4)).first;
    expect(seenByB.logs, isEmpty);

    uid = 'user-a';
    await queue.flush();
    expect(server.logs.keys, ['a-log']);
  });

  group('pull', () {
    final now = DateTime(2026, 12, 4, 12);
    Map<String, Object?> serverLog(String clientId, String date) => {
      'client_id': clientId,
      'user_id': 'user-a',
      'food_id': null,
      'log_date': date,
      'meal': 'dinner',
      'label': 'Dal tadka',
      'serving_label': null,
      'grams': 200,
      'kcal': 260,
      'protein_g': 12,
      'carbs_g': 30.5,
      'fat_g': 9,
      'source': 'search',
      'photo_path': null,
      'created_at': '2026-12-04T14:00:00Z',
    };

    test('brings in logs made on another phone, but not old ones', () async {
      server.logs['other'] = serverLog('other', '2026-12-04');
      server.logs['old'] = serverLog('old', '2026-10-01');
      await queue.pull(now: now);

      final day = await repo.watchDay(DateTime(2026, 12, 4)).first;
      expect(day.logs.single.label, 'Dal tadka');
      expect(day.logs.single.servingLabel, '');
      expect(await pendingLogs(), 0); // already on the server
      expect(await db.select(db.localFoodLogs).get(), hasLength(1));
    });

    test('never overwrites a local log or a pending water tap', () async {
      await repo.addLogs([_log('c1')]);
      await pumpEventQueue();
      server.logs['c1'] = {...serverLog('c1', '2026-12-04'), 'label': 'X'};
      server.offline = true;
      await repo.setWater(DateTime(2026, 12, 4), 4);
      await pumpEventQueue();
      server
        ..offline = false
        ..water['user-a|2026-12-04'] = 2
        ..water['user-a|2026-12-03'] = 7;

      await queue.pull(now: now);

      final local = await db.select(db.localFoodLogs).getSingle();
      expect(local.label, 'Paneer bhurji');
      final water = {
        for (final w in await db.select(db.localWaterLogs).get())
          w.logDate: (w.glasses, w.synced),
      };
      expect(water['2026-12-04'], (4, false)); // the tap still wins
      expect(water['2026-12-03'], (7, true));
    });

    test("other users' rows and offline pulls change nothing", () async {
      server.logs['b'] = {...serverLog('b', '2026-12-04'), 'user_id': 'b'};
      await queue.pull(now: now);
      server.offline = true;
      await queue.pull(now: now);
      expect(await db.select(db.localFoodLogs).get(), isEmpty);
    });
  });

  test('signed out: writes are refused, not silently dropped', () async {
    uid = null;
    final result = await repo.addLogs([_log('c1')]);
    expect(result, isA<Failure<Unit>>());
  });

  group('streakDays', () {
    final today = DateTime(2026, 12, 4);

    test('counts back from today', () {
      expect(streakDays({'2026-12-04', '2026-12-03', '2026-12-02'}, today), 3);
    });

    test('a gap ends the streak', () {
      expect(streakDays({'2026-12-04', '2026-12-02'}, today), 1);
    });

    test("today not logged yet keeps yesterday's streak alive", () {
      expect(streakDays({'2026-12-03', '2026-12-02'}, today), 2);
    });

    test('crosses month boundaries', () {
      expect(
        streakDays({
          '2026-12-01',
          '2026-11-30',
          '2026-11-29',
        }, DateTime(2026, 12)), // 1 Dec
        3,
      );
    });

    test('nothing logged', () {
      expect(streakDays({}, today), 0);
    });
  });

  test('recent day totals start yesterday; unlogged days are null', () async {
    await repo.addLogs([
      _log('d1a', date: DateTime(2026, 12), kcal: 600),
      _log('d1b', date: DateTime(2026, 12), kcal: 400),
      _log('d3', date: DateTime(2026, 12, 3), kcal: 1200),
      _log('today', kcal: 900), // today is still in progress: not counted
      _log('nov', date: DateTime(2026, 11, 30), kcal: 50), // outside the window
    ]);
    uid = 'user-b';
    await repo.addLogs([_log('b2', date: DateTime(2026, 12, 2), kcal: 999)]);
    uid = 'user-a';

    final day = await repo.watchDay(DateTime(2026, 12, 4)).first;

    expect(day.recentDaysKcal, [1200, null, 1000]);
  });

  test(
    'repeat: the latest earlier day of that meal, copied as new logs',
    () async {
      await repo.addLogs([
        _log('old', date: DateTime(2026, 11, 30), label: 'Koshari'),
        _log('l1', date: DateTime(2026, 12, 2), label: 'Ful'),
        _log('l2', date: DateTime(2026, 12, 2), label: 'Taameya'),
        _log('dinner', date: DateTime(2026, 12, 3), meal: MealType.dinner),
        _log('today', label: 'Rice'), // today itself is never repeated
        _log('too-old', date: DateTime(2026, 11, 26), meal: MealType.breakfast),
      ]);
      final today = DateTime(2026, 12, 4);
      final day = await repo.watchDay(today).first;

      final lunch = day.previousMeal(MealType.lunch);
      expect(lunch.map((l) => l.label), ['Ful', 'Taameya']);
      expect(day.previousMeal(MealType.breakfast), isEmpty); // > 7 days back

      final copies = repeatLogs(lunch, today);
      await repo.addLogs(copies);
      final after = await repo.watchDay(today).first;
      expect(after.logsFor(MealType.lunch).map((l) => l.label), [
        'Rice',
        'Ful',
        'Taameya',
      ]);
      expect(copies.map((l) => l.clientId), isNot(contains('l1')));
      expect(copies.every((l) => l.logDate == today), isTrue);
    },
  );
}
