import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_db.g.dart';

/// On-device copy of `food_logs`. Written first; `synced` flips once the
/// row is upserted to Supabase (see sync_queue.dart).
class LocalFoodLogs extends Table {
  TextColumn get clientId => text()();
  TextColumn get userId => text()();
  TextColumn get foodId => text().nullable()();

  /// `yyyy-MM-dd` in the device's local time zone.
  TextColumn get logDate => text()();
  TextColumn get meal => text()();
  TextColumn get label => text()();
  TextColumn get servingLabel => text()();
  RealColumn get grams => real()();
  RealColumn get kcal => real()();
  RealColumn get proteinG => real()();
  RealColumn get carbsG => real()();
  RealColumn get fatG => real()();
  TextColumn get source => text()();
  TextColumn get photoPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {clientId};
}

/// On-device copy of `water_logs`: one row per user per day.
class LocalWaterLogs extends Table {
  TextColumn get userId => text()();
  TextColumn get logDate => text()();
  IntColumn get glasses => integer()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {userId, logDate};
}

/// `food_logs` rows deleted on this phone that the server has not removed yet.
/// Kept until the delete uploads, so a pull cannot bring the row back.
class PendingLogDeletes extends Table {
  TextColumn get clientId => text()();
  TextColumn get userId => text()();

  @override
  Set<Column<Object>> get primaryKey => {clientId};
}

@DriftDatabase(tables: [LocalFoodLogs, LocalWaterLogs, PendingLogDeletes])
class LocalDb extends _$LocalDb {
  LocalDb([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'fuelcrew'));

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(localFoodLogs, localFoodLogs.photoPath);
      }
      if (from < 3) {
        await m.createTable(pendingLogDeletes);
      }
    },
  );
}

@Riverpod(keepAlive: true)
LocalDb localDb(Ref ref) {
  final db = LocalDb();
  ref.onDispose(db.close);
  return db;
}
