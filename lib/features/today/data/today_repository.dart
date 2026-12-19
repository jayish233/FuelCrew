import 'dart:async';

import 'package:drift/drift.dart';
import 'package:fuelcrew/app/env.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:fuelcrew/services/local_db.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';
import 'package:fuelcrew/services/sync_queue.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'today_repository.g.dart';

const waterGoal = 8;

abstract class TodayRepository {
  /// Emits the day now and again after every local write.
  Stream<TodayData> watchDay(DateTime day);

  Future<Result<Unit>> addLogs(List<FoodLog> logs);

  /// Replaces an existing log (same `clientId`); syncs as an upsert.
  Future<Result<Unit>> updateLog(FoodLog log);

  /// Removes a log here and queues the server delete until it uploads.
  Future<Result<Unit>> deleteLog(FoodLog log);

  Future<Result<Unit>> setWater(DateTime day, int glasses);
}

/// In-memory days for running without `.env.json`. Every day opens with the
/// same sample meals; edits and deletes only touch the day they happen on.
final class FixtureTodayRepository implements TodayRepository {
  final _days = <String, TodayData>{};
  final _changes = StreamController<TodayData>.broadcast();

  @override
  Stream<TodayData> watchDay(DateTime day) async* {
    final key = isoDay(day);
    yield _dayFor(day);
    yield* _changes.stream.where((d) => isoDay(d.date) == key);
  }

  @override
  Future<Result<Unit>> addLogs(List<FoodLog> logs) async {
    for (final log in logs) {
      final day = _dayFor(log.logDate);
      _emit(day.copyWith(logs: [...day.logs, log]));
    }
    return const Success(unit);
  }

  @override
  Future<Result<Unit>> updateLog(FoodLog log) async {
    final day = _dayFor(log.logDate);
    _emit(
      day.copyWith(
        logs: [
          for (final existing in day.logs)
            if (existing.clientId == log.clientId) log else existing,
        ],
      ),
    );
    return const Success(unit);
  }

  @override
  Future<Result<Unit>> deleteLog(FoodLog log) async {
    final day = _dayFor(log.logDate);
    _emit(
      day.copyWith(
        logs: [
          for (final existing in day.logs)
            if (existing.clientId != log.clientId) existing,
        ],
      ),
    );
    return const Success(unit);
  }

  @override
  Future<Result<Unit>> setWater(DateTime day, int glasses) async {
    _emit(_dayFor(day).copyWith(waterGlasses: glasses));
    return const Success(unit);
  }

  TodayData _dayFor(DateTime day) {
    final date = dateOnly(day);
    return _days.putIfAbsent(isoDay(date), () => _seedDay(date));
  }

  void _emit(TodayData day) {
    _days[isoDay(day.date)] = day;
    _changes.add(day);
  }

  static TodayData _seedDay(DateTime date) {
    return TodayData(
      date: date,
      streakDays: 12,
      waterGlasses: 5,
      waterGoal: waterGoal,
      logs: [
        FoodLog(
          id: 'log-oats',
          clientId: '3f1c0a2e-7b64-4d1a-9e2f-6c8b0d4a11a1',
          logDate: date,
          meal: MealType.breakfast,
          label: 'Masala oats',
          servingLabel: '1 bowl',
          grams: 250,
          kcal: 310,
          proteinG: 16,
          carbsG: 50,
          fatG: 6,
          source: 'search',
        ),
        FoodLog(
          id: 'log-eggs',
          clientId: '8a2d6c41-1f90-4b77-a3e5-2d9c7b10e442',
          logDate: date,
          meal: MealType.breakfast,
          label: 'Boiled eggs',
          servingLabel: '3 pcs',
          grams: 150,
          kcal: 210,
          proteinG: 19,
          carbsG: 1,
          fatG: 8,
          source: 'search',
        ),
        FoodLog(
          id: 'log-roti',
          clientId: 'b71e9a03-55c2-4f18-8d66-0a4e3c9b7721',
          logDate: date,
          meal: MealType.lunch,
          label: 'Roti',
          servingLabel: '3 pcs',
          grams: 120,
          kcal: 360,
          proteinG: 12,
          carbsG: 62,
          fatG: 4,
          source: 'search',
        ),
        FoodLog(
          id: 'log-paneer',
          clientId: 'c04f2b88-6e11-4a9d-91c3-7f5a2e8d3340',
          logDate: date,
          meal: MealType.lunch,
          label: 'Paneer bhurji',
          servingLabel: '150 g',
          grams: 150,
          kcal: 390,
          proteinG: 40,
          carbsG: 6,
          fatG: 16,
          source: 'search',
        ),
        FoodLog(
          id: 'log-dal',
          clientId: 'd9e83a17-2c44-4b60-a851-1f6d0c5e9982',
          logDate: date,
          meal: MealType.lunch,
          label: 'Dal tadka',
          servingLabel: '1 katori',
          grams: 180,
          kcal: 150,
          proteinG: 14,
          carbsG: 23,
          fatG: 6,
          source: 'search',
        ),
      ],
      // Yesterday's dinner, so "Repeat" shows without a backend.
      recentLogs: [
        FoodLog(
          id: 'log-koshari',
          clientId: 'e2b47c90-3d1a-4f6e-8a25-9c0d7e1f4a53',
          logDate: DateTime(date.year, date.month, date.day - 1),
          meal: MealType.dinner,
          label: 'Koshari',
          servingLabel: '1 plate',
          grams: 350,
          kcal: 525,
          proteinG: 17.5,
          carbsG: 87.5,
          fatG: 10.5,
          source: 'search',
        ),
      ],
    );
  }
}

/// Drift is the source of truth for the signed-in user's day; [SyncQueue]
/// pushes every write to Supabase in the background.
final class LocalTodayRepository implements TodayRepository {
  LocalTodayRepository({
    required this._db,
    required this._sync,
    required this._currentUserId,
  });

  final LocalDb _db;
  final SyncQueue _sync;
  final String? Function() _currentUserId;

  @override
  Stream<TodayData> watchDay(DateTime day) {
    // A Drift query stream emits once, then after every write to these
    // tables, and cancels cleanly (an async* + tableUpdates loop did not).
    return _db
        .customSelect(
          'SELECT 1',
          readsFrom: {
            _db.localFoodLogs,
            _db.localWaterLogs,
            _db.pendingLogDeletes,
          },
        )
        .watch()
        .asyncMap((_) => _load(day));
  }

  @override
  Future<Result<Unit>> addLogs(List<FoodLog> logs) => _write((uid) async {
    await _db.batch((batch) {
      batch.insertAll(_db.localFoodLogs, [
        for (final log in logs)
          LocalFoodLogsCompanion.insert(
            clientId: log.clientId,
            userId: uid,
            foodId: Value(log.foodId),
            logDate: isoDay(log.logDate),
            meal: log.meal.name,
            label: log.label,
            servingLabel: log.servingLabel,
            grams: log.grams,
            kcal: log.kcal,
            proteinG: log.proteinG,
            carbsG: log.carbsG,
            fatG: log.fatG,
            source: log.source,
            photoPath: Value(log.photoPath),
            createdAt: DateTime.now(),
          ),
      ], mode: InsertMode.insertOrIgnore); // same client_id twice = one log
    });
  });

  @override
  Future<Result<Unit>> updateLog(FoodLog log) => _write((uid) async {
    // `synced: false` makes the queue upsert the edited row on `client_id`.
    await (_db.update(_db.localFoodLogs)..where(
          (t) => t.clientId.equals(log.clientId) & t.userId.equals(uid),
        ))
        .write(
          LocalFoodLogsCompanion(
            logDate: Value(isoDay(log.logDate)),
            meal: Value(log.meal.name),
            label: Value(log.label),
            servingLabel: Value(log.servingLabel),
            grams: Value(log.grams),
            kcal: Value(log.kcal),
            proteinG: Value(log.proteinG),
            carbsG: Value(log.carbsG),
            fatG: Value(log.fatG),
            synced: const Value(false),
          ),
        );
  });

  @override
  Future<Result<Unit>> deleteLog(FoodLog log) => _write((uid) async {
    await _db.transaction(() async {
      await (_db.delete(_db.localFoodLogs)..where(
            (t) => t.clientId.equals(log.clientId) & t.userId.equals(uid),
          ))
          .go();
      await _db
          .into(_db.pendingLogDeletes)
          .insertOnConflictUpdate(
            PendingLogDeletesCompanion.insert(
              clientId: log.clientId,
              userId: uid,
            ),
          );
    });
  });

  @override
  Future<Result<Unit>> setWater(DateTime day, int glasses) => _write((uid) {
    return _db
        .into(_db.localWaterLogs)
        .insertOnConflictUpdate(
          LocalWaterLogsCompanion.insert(
            userId: uid,
            logDate: isoDay(day),
            glasses: glasses,
            synced: const Value(false),
          ),
        );
  });

  Future<Result<Unit>> _write(Future<void> Function(String uid) write) async {
    final uid = _currentUserId();
    if (uid == null) {
      return const Failure('Not signed in');
    }
    try {
      await write(uid);
    } on Exception {
      return const Failure('Could not save on this phone. Try again.');
    }
    unawaited(_sync.flush());
    return const Success(unit);
  }

  Future<TodayData> _load(DateTime day) async {
    final uid = _currentUserId();
    final empty = TodayData(
      date: day,
      streakDays: 0,
      waterGlasses: 0,
      waterGoal: waterGoal,
      logs: const [],
    );
    if (uid == null) {
      return empty;
    }
    final key = isoDay(day);
    final rows =
        await (_db.select(_db.localFoodLogs)
              ..where((t) => t.userId.equals(uid) & t.logDate.equals(key))
              ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
            .get();
    final water =
        await (_db.select(_db.localWaterLogs)
              ..where((t) => t.userId.equals(uid) & t.logDate.equals(key)))
            .getSingleOrNull();
    final days = _db.selectOnly(_db.localFoodLogs, distinct: true)
      ..addColumns([_db.localFoodLogs.logDate])
      ..where(_db.localFoodLogs.userId.equals(uid));
    final logged = {
      for (final row in await days.get()) row.read(_db.localFoodLogs.logDate)!,
    };
    return empty.copyWith(
      streakDays: streakDays(logged, day),
      waterGlasses: water?.glasses ?? 0,
      logs: [for (final row in rows) _toLog(row)],
      recentDaysKcal: await _recentDaysKcal(uid, day),
      recentLogs: await _recentLogs(uid, day),
    );
  }

  /// Logs from the [repeatDays] days before [day], oldest first.
  Future<List<FoodLog>> _recentLogs(String uid, DateTime day) async {
    final keys = [
      for (var i = 1; i <= repeatDays; i++)
        isoDay(DateTime(day.year, day.month, day.day - i)),
    ];
    final rows =
        await (_db.select(_db.localFoodLogs)
              ..where((t) => t.userId.equals(uid) & t.logDate.isIn(keys))
              ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
            .get();
    return [for (final row in rows) _toLog(row)];
  }

  /// Totals for the [lowIntakeDays] days before [day], yesterday first.
  Future<List<double?>> _recentDaysKcal(String uid, DateTime day) async {
    final keys = [
      for (var i = 1; i <= lowIntakeDays; i++)
        isoDay(DateTime(day.year, day.month, day.day - i)),
    ];
    final logs = _db.localFoodLogs;
    final total = logs.kcal.sum();
    final query = _db.selectOnly(logs)
      ..addColumns([logs.logDate, total])
      ..where(logs.userId.equals(uid) & logs.logDate.isIn(keys))
      ..groupBy([logs.logDate]);
    final byDay = {
      for (final row in await query.get())
        row.read(logs.logDate)!: row.read(total),
    };
    return [for (final key in keys) byDay[key]];
  }

  static FoodLog _toLog(LocalFoodLog row) => FoodLog(
    id: row.clientId,
    clientId: row.clientId,
    logDate: DateTime.parse(row.logDate), // "yyyy-MM-dd" = local midnight
    meal: MealType.values.byName(row.meal),
    label: row.label,
    servingLabel: row.servingLabel,
    grams: row.grams,
    kcal: row.kcal,
    proteinG: row.proteinG,
    carbsG: row.carbsG,
    fatG: row.fatG,
    source: row.source,
    foodId: row.foodId,
    photoPath: row.photoPath,
  );
}

@Riverpod(keepAlive: true)
TodayRepository todayRepository(Ref ref) {
  if (!Env.hasSupabase) {
    return FixtureTodayRepository();
  }
  final auth = Supabase.instance.client.auth;
  return LocalTodayRepository(
    db: ref.watch(localDbProvider),
    sync: ref.watch(syncQueueProvider),
    currentUserId: () => auth.currentUser?.id,
  );
}
