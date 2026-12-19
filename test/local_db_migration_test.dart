import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/services/local_db.dart';

void main() {
  test('Drift v2 -> v3 keeps logs and adds pending_log_deletes', () async {
    final db = LocalDb(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute('''
            CREATE TABLE local_food_logs (
              client_id TEXT NOT NULL, user_id TEXT NOT NULL, food_id TEXT,
              log_date TEXT NOT NULL, meal TEXT NOT NULL, label TEXT NOT NULL,
              serving_label TEXT NOT NULL, grams REAL NOT NULL,
              kcal REAL NOT NULL, protein_g REAL NOT NULL,
              carbs_g REAL NOT NULL, fat_g REAL NOT NULL,
              source TEXT NOT NULL, created_at INTEGER NOT NULL,
              synced INTEGER NOT NULL DEFAULT 0, photo_path TEXT,
              PRIMARY KEY (client_id))''')
          ..execute('''
            CREATE TABLE local_water_logs (
              user_id TEXT NOT NULL, log_date TEXT NOT NULL,
              glasses INTEGER NOT NULL, synced INTEGER NOT NULL DEFAULT 0,
              PRIMARY KEY (user_id, log_date))''')
          ..execute('''
            INSERT INTO local_food_logs (
              client_id, user_id, log_date, meal, label, serving_label,
              grams, kcal, protein_g, carbs_g, fat_g, source, created_at,
              synced, photo_path)
            VALUES ('old', 'u1', '2026-12-03', 'lunch', 'Roti', '1 roti',
              40, 120, 4, 20, 2, 'search', 0, 1, 'u1/p.jpg')''')
          ..execute('PRAGMA user_version = 2'),
      ),
    );
    addTearDown(db.close);

    final old = await db.select(db.localFoodLogs).getSingle();
    expect(old.label, 'Roti');
    expect(old.photoPath, 'u1/p.jpg');

    await db
        .into(db.pendingLogDeletes)
        .insert(
          PendingLogDeletesCompanion.insert(clientId: 'old', userId: 'u1'),
        );
    final pending = await db.select(db.pendingLogDeletes).getSingle();
    expect(pending.clientId, 'old');
    expect(pending.userId, 'u1');
  });
}
