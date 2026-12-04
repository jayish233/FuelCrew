import 'dart:async';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:flutter/widgets.dart';
import 'package:fuelcrew/features/auth/presentation/session_controller.dart';
import 'package:fuelcrew/services/local_db.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'sync_queue.g.dart';

/// Where pending rows go. Upserts must be idempotent (food logs on
/// `client_id`, water on `user_id,log_date`).
abstract interface class SyncUploader {
  Future<void> upsertFoodLogs(List<Map<String, Object?>> rows);

  Future<void> upsertWater(List<Map<String, Object?>> rows);
}

final class SupabaseSyncUploader implements SyncUploader {
  SupabaseSyncUploader(this._client);

  final SupabaseClient _client;

  @override
  Future<void> upsertFoodLogs(List<Map<String, Object?>> rows) =>
      _client.from('food_logs').upsert(rows, onConflict: 'client_id');

  @override
  Future<void> upsertWater(List<Map<String, Object?>> rows) =>
      _client.from('water_logs').upsert(rows, onConflict: 'user_id,log_date');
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

    final logs =
        await (_db.select(_db.localFoodLogs)
              ..where((t) => t.userId.equals(uid) & t.synced.equals(false)))
            .get();
    if (logs.isNotEmpty) {
      await _uploader.upsertFoodLogs([for (final log in logs) _logRow(log)]);
      // Logs are immutable once written, so marking by id is safe.
      await (_db.update(_db.localFoodLogs)
            ..where((t) => t.clientId.isIn([for (final l in logs) l.clientId])))
          .write(const LocalFoodLogsCompanion(synced: Value(true)));
    }

    final water =
        await (_db.select(_db.localWaterLogs)
              ..where((t) => t.userId.equals(uid) & t.synced.equals(false)))
            .get();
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
    onResume: () => unawaited(queue.flush()),
  );
  ref
    ..listen(sessionControllerProvider, (_, status) {
      if (status == SessionStatus.ready) {
        unawaited(queue.flush()); // upload what was logged before sign-out
      }
    })
    ..onDispose(() {
      lifecycle.dispose();
      queue.dispose();
    });
  unawaited(queue.flush());
  return queue;
}
