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

@DriftDatabase(tables: [LocalFoodLogs, LocalWaterLogs])
class LocalDb extends _$LocalDb {
  LocalDb([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'fuelcrew'));

  @override
  int get schemaVersion => 1;
}

@Riverpod(keepAlive: true)
LocalDb localDb(Ref ref) {
  final db = LocalDb();
  ref.onDispose(db.close);
  return db;
}
