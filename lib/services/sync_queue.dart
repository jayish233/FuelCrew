import 'dart:async';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:flutter/widgets.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/features/auth/presentation/session_controller.dart';
import 'package:fuelcrew/services/local_db.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'sync_queue.g.dart';

/// Where pending rows go, and where rows from other devices come from.
/// Upserts must be idempotent (food logs on `client_id`, water on
/// `user_id,log_date`).
abstract interface class SyncUploader {
  Future<void> upsertFoodLogs(List<Map<String, Object?>> rows);

  /// Removes rows by `client_id` (RLS limits this to the caller's own logs).
  Future<void> deleteFoodLogs(List<String> clientIds);

  Future<void> upsertWater(List<Map<String, Object?>> rows);

  /// [userId]'s own rows dated [since] (`yyyy-MM-dd`) or later.
  Future<List<Map<String, Object?>>> fetchFoodLogs(String userId, String since);

  Future<List<Map<String, Object?>>> fetchWater(String userId, String since);
}

final class SupabaseSyncUploader implements SyncUploader {
  SupabaseSyncUploader(this._client);

  final SupabaseClient _client;

  @override
  Future<void> upsertFoodLogs(List<Map<String, Object?>> rows) =>
      _client.from('food_logs').upsert(rows, onConflict: 'client_id');

  @override
  Future<void> deleteFoodLogs(List<String> clientIds) async {
    await _client.from('food_logs').delete().inFilter('client_id', clientIds);
  }

  @override
  Future<void> upsertWater(List<Map<String, Object?>> rows) =>
      _client.from('water_logs').upsert(rows, onConflict: 'user_id,log_date');

  // RLS also returns crewmates' rows, so filter on the user.
  @override
  Future<List<Map<String, Object?>>> fetchFoodLogs(
    String userId,
    String since,
  ) => _client
      .from('food_logs')
      .select()
      .eq('user_id', userId)
      .gte('log_date', since);

  @override
  Future<List<Map<String, Object?>>> fetchWater(String userId, String since) =>
      _client
          .from('water_logs')
          .select('log_date, glasses')
          .eq('user_id', userId)
          .gte('log_date', since);
}

/// Uploads unsynced Drift rows for the signed-in user. Call [flush] after
/// every local write; failures (offline, server down) leave rows pending and
/// retry with backoff, so airplane mode catches up once the network returns.
class SyncQueue {
  SyncQueue({
    required this._db,
    required this._uploader,
    required this._currentUserId,
  });

  final LocalDb _db;
  final SyncUploader _uploader;
  final String? Function() _currentUserId;

  /// How far back [pull] copies server rows into Drift.
  static const pullDays = 30;

  static const minBackoff = Duration(seconds: 30);
  static const maxBackoff = Duration(minutes: 5);

  Duration _backoff = minBackoff;
  Timer? _retry;
  bool _running = false;
  bool _rerun = false;

  /// True while a retry is scheduled after a failed upload.
  bool get waitingToRetry => _retry?.isActive ?? false;

  Future<void> flush() async {
    if (_running) {
      _rerun = true; // a write landed mid-flush; go round again
      return;
    }
    _running = true;
    try {
      do {
        _rerun = false;
        await _flushOnce();
      } while (_rerun);
      _retry?.cancel();
      _backoff = minBackoff;
    } on Exception {
      // Rows stay pending; nothing is lost. Retry later.
      _scheduleRetry();
    } finally {
      _running = false;
    }
  }

  /// Uploads what is pending, then copies the user's last [pullDays] days
  /// from the server, so logs made on another phone show here too.
  Future<void> sync() async {
    await flush();
    await pull();
  }

  /// Server rows never replace local ones: a log with a known `client_id`
  /// is skipped, and water only overwrites a day with no pending tap.
  /// Offline is fine: the next resume or sign-in tries again.
  Future<void> pull({DateTime? now}) async {
    final uid = _currentUserId();
    if (uid == null) {
      return;
    }
    final today = now ?? DateTime.now();
    final since = isoDay(
      DateTime(today.year, today.month, today.day - pullDays),
    );
    final List<Map<String, Object?>> logs;
    final List<Map<String, Object?>> water;
    try {
      logs = await _uploader.fetchFoodLogs(uid, since);
      water = await _uploader.fetchWater(uid, since);
    } on Exception {
      return;
    }
    if (_currentUserId() != uid) {
      return; // signed out or switched user mid-pull
    }
    // An offline delete has not reached the server yet, so the row still
    // comes back in [logs]; skip it or it would reappear on Today.
    final pendingDeletes = {
      for (final row
          in await (_db.select(_db.pendingLogDeletes)
                ..where((t) => t.userId.equals(uid)))
              .get())
        row.clientId,
    };
    await _db.batch((batch) {
      batch.insertAll(_db.localFoodLogs, [
        for (final row in logs)
          if (!pendingDeletes.contains(row['client_id'])) _fromServer(row, uid),
      ], mode: InsertMode.insertOrIgnore);
      for (final row in water) {
        final glasses = (row['glasses']! as num).toInt();
        batch.insert(
          _db.localWaterLogs,
          LocalWaterLogsCompanion.insert(
            userId: uid,
            logDate: row['log_date']! as String,
            glasses: glasses,
            synced: const Value(true),
          ),
          onConflict: DoUpdate<$LocalWaterLogsTable, LocalWaterLog>(
            (_) => LocalWaterLogsCompanion(glasses: Value(glasses)),
            where: (old) => old.synced.equals(true),
          ),
        );
      }
    });
  }

  void dispose() => _retry?.cancel();

  void _scheduleRetry() {
    _retry?.cancel();
    _retry = Timer(_backoff, () => unawaited(flush()));
    _backoff = Duration(
      seconds: min(_backoff.inSeconds * 2, maxBackoff.inSeconds),
    );
  }

  Future<void> _flushOnce() async {
    final uid = _currentUserId();
    if (uid == null) {
      return; // never upload one user's rows under another session
    }

    // Deletes go up before inserts/edits: a log changed and then deleted on
    // this phone must end up gone on the server, not resurrected by the upsert.
    final deletes = await (_db.select(
      _db.pendingLogDeletes,
    )..where((t) => t.userId.equals(uid))).get();
    if (deletes.isNotEmpty) {
      final ids = [for (final d in deletes) d.clientId];
      await _uploader.deleteFoodLogs(ids);
      await (_db.delete(_db.pendingLogDeletes)..where(
            (t) => t.userId.equals(uid) & t.clientId.isIn(ids),
          ))
          .go();
    }

    final logs = await (_db.select(
      _db.localFoodLogs,
    )..where((t) => t.userId.equals(uid) & t.synced.equals(false))).get();
    if (logs.isNotEmpty) {
      await _uploader.upsertFoodLogs([for (final log in logs) _logRow(log)]);
      for (final log in logs) {
        // Only if unchanged: an edit made during the upload stays pending.
        await (_db.update(_db.localFoodLogs)..where(
              (t) =>
                  t.clientId.equals(log.clientId) &
                  t.synced.equals(false) &
                  t.logDate.equals(log.logDate) &
                  t.meal.equals(log.meal) &
                  t.label.equals(log.label) &
                  t.servingLabel.equals(log.servingLabel) &
                  t.grams.equals(log.grams) &
                  t.kcal.equals(log.kcal) &
                  t.proteinG.equals(log.proteinG) &
                  t.carbsG.equals(log.carbsG) &
                  t.fatG.equals(log.fatG),
            ))
            .write(const LocalFoodLogsCompanion(synced: Value(true)));
      }
    }

    final water = await (_db.select(
      _db.localWaterLogs,
    )..where((t) => t.userId.equals(uid) & t.synced.equals(false))).get();
    if (water.isNotEmpty) {
      await _uploader.upsertWater([
        for (final w in water)
          {'user_id': uid, 'log_date': w.logDate, 'glasses': w.glasses},
      ]);
      for (final w in water) {
        // Only if unchanged: a tap during the upload must stay pending.
        await (_db.update(_db.localWaterLogs)..where(
              (t) =>
                  t.userId.equals(uid) &
                  t.logDate.equals(w.logDate) &
                  t.glasses.equals(w.glasses),
            ))
            .write(const LocalWaterLogsCompanion(synced: Value(true)));
      }
    }
  }

  static LocalFoodLogsCompanion _fromServer(
    Map<String, Object?> row,
    String uid,
  ) {
    double n(String key) => (row[key] as num?)?.toDouble() ?? 0;
    return LocalFoodLogsCompanion.insert(
      clientId: row['client_id']! as String,
      userId: uid,
      foodId: Value(row['food_id'] as String?),
      logDate: row['log_date']! as String,
      meal: row['meal']! as String,
      label: row['label']! as String,
      servingLabel: row['serving_label'] as String? ?? '',
      grams: n('grams'),
      kcal: n('kcal'),
      proteinG: n('protein_g'),
      carbsG: n('carbs_g'),
      fatG: n('fat_g'),
      source: row['source']! as String,
      photoPath: Value(row['photo_path'] as String?),
      createdAt: DateTime.parse(row['created_at']! as String).toLocal(),
      synced: const Value(true),
    );
  }

  static Map<String, Object?> _logRow(LocalFoodLog log) => {
    'client_id': log.clientId,
    'user_id': log.userId,
    'food_id': log.foodId,
    'log_date': log.logDate,
    'meal': log.meal,
    'label': log.label,
    'serving_label': log.servingLabel,
    'grams': log.grams,
    'kcal': log.kcal,
    'protein_g': log.proteinG,
    'carbs_g': log.carbsG,
    'fat_g': log.fatG,
    'source': log.source,
    'photo_path': log.photoPath,
    'created_at': log.createdAt.toUtc().toIso8601String(),
  };
}

/// Supabase mode only (the fixture Today repository never syncs).
@Riverpod(keepAlive: true)
SyncQueue syncQueue(Ref ref) {
  final client = Supabase.instance.client;
  final queue = SyncQueue(
    db: ref.watch(localDbProvider),
    uploader: SupabaseSyncUploader(client),
    currentUserId: () => client.auth.currentUser?.id,
  );
  final lifecycle = AppLifecycleListener(
    onResume: () => unawaited(queue.sync()),
  );
  ref
    ..listen(sessionControllerProvider, (_, status) {
      if (status == SessionStatus.ready) {
        // Upload what was logged before sign-out, then fetch other devices'.
        unawaited(queue.sync());
      }
    })
    ..onDispose(() {
      lifecycle.dispose();
      queue.dispose();
    });
  unawaited(queue.sync());
  return queue;
}
