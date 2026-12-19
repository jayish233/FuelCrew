import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/food/data/food_repository.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/features/food/domain/scan_item.dart';
import 'package:fuelcrew/features/food/presentation/scan_controller.dart';
import 'package:fuelcrew/features/today/data/today_repository.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:fuelcrew/services/local_db.dart';

final class _FakeFoods implements FoodRepository {
  Result<List<ScanItem>> scanResult = const Success([]);
  Result<String> uploadResult = const Success('uid/photo.jpg');
  int uploads = 0;

  @override
  Future<Result<List<ScanItem>>> scanPhoto(
    Uint8List image,
    String mime,
  ) async => scanResult;

  @override
  Future<Result<String>> uploadMealPhoto(Uint8List image, String mime) async {
    uploads++;
    return uploadResult;
  }

  @override
  Future<Result<List<FoodItem>>> search({
    required String query,
    required FoodTab tab,
  }) => throw UnimplementedError();

  @override
  Future<Result<List<FoodItem>>> searchOpenFoodFacts(String query) =>
      throw UnimplementedError();

  @override
  Future<Result<FoodItem?>> findByBarcode(String barcode) =>
      throw UnimplementedError();

  @override
  Future<Result<FoodItem>> createFood(FoodItem food) =>
      throw UnimplementedError();

  @override
  Future<Result<FoodItem>> updateFood(FoodItem food) =>
      throw UnimplementedError();

  @override
  Future<Result<Unit>> deleteFood(String id) => throw UnimplementedError();

  @override
  Future<Result<Unit>> setFavorite(String foodId, {required bool favorite}) =>
      throw UnimplementedError();

  @override
  Future<Result<FoodItem>> ensureStored(FoodItem food) =>
      throw UnimplementedError();
}

final class _FakeToday implements TodayRepository {
  final logged = <FoodLog>[];

  @override
  Stream<TodayData> watchDay(DateTime day) => const Stream.empty();

  @override
  Future<Result<Unit>> addLogs(List<FoodLog> logs) async {
    logged.addAll(logs);
    return const Success(unit);
  }

  @override
  Future<Result<Unit>> updateLog(FoodLog log) => throw UnimplementedError();

  @override
  Future<Result<Unit>> deleteLog(FoodLog log) => throw UnimplementedError();

  @override
  Future<Result<Unit>> setWater(DateTime day, int glasses) =>
      throw UnimplementedError();
}

const _dal = ScanItem(
  id: 'a',
  name: 'Dal tadka',
  grams: 150,
  kcalPer100g: 116,
  proteinPer100g: 6,
  carbsPer100g: 15,
  fatPer100g: 3.5,
  confidence: ScanConfidence.high,
  foodId: 'food-dal',
);

void main() {
  group('scanItemsFromJson', () {
    test('turns whole-portion values into per-100 g rows', () {
      final items = scanItemsFromJson({
        'items': [
          {
            'name': 'Roti',
            'grams': 80,
            'kcal': 240,
            'protein_g': 8,
            'carbs_g': 40,
            'fat_g': 4.8,
            'confidence': 'high',
            'food_id': 'food-roti',
          },
          {'name': 'Pickle', 'grams': 10, 'kcal': 16},
        ],
      });
      expect(items, hasLength(2));
      expect(items[0].kcalPer100g, 300);
      expect(items[0].fatPer100g, closeTo(6, 1e-9));
      expect(items[0].confidence, ScanConfidence.high);
      expect(items[0].foodId, 'food-roti');
      expect(items[1].confidence, ScanConfidence.checkPortion);
      expect(items[1].proteinPer100g, 0);
      expect(items[0].id, isNot(items[1].id));
    });

    test('drops nameless and zero-gram rows, tolerates garbage', () {
      expect(
        scanItemsFromJson({
          'items': [
            {'name': '', 'grams': 100},
            {'name': 'Air', 'grams': 0},
            'roti',
          ],
        }),
        isEmpty,
      );
      expect(scanItemsFromJson(null), isEmpty);
      expect(scanItemsFromJson({'items': 'nope'}), isEmpty);
    });
  });

  group('ScanController', () {
    late _FakeFoods foods;
    late _FakeToday today;
    late ProviderContainer container;
    final photo = Uint8List.fromList([1, 2, 3]);

    setUp(() {
      foods = _FakeFoods();
      today = _FakeToday();
      container = ProviderContainer(
        overrides: [
          foodRepositoryProvider.overrideWithValue(foods),
          todayRepositoryProvider.overrideWithValue(today),
        ],
      )..listen(scanControllerProvider, (_, _) {});
    });
    tearDown(() => container.dispose());

    ScanController notifier() =>
        container.read(scanControllerProvider.notifier);

    test('a scan fills the review rows and logs nothing', () async {
      foods.scanResult = const Success([_dal]);
      expect(await notifier().scan(photo, 'image/jpeg'), isNull);
      final state = container.read(scanControllerProvider);
      expect(state.items, [_dal]);
      expect(state.scanning, isFalse);
      expect(today.logged, isEmpty);
    });

    test('an empty plate says nothing was found', () async {
      foods.scanResult = const Success([]);
      expect(
        await notifier().scan(photo, 'image/jpeg'),
        'No food found in that photo.',
      );
      expect(container.read(scanControllerProvider).items, isEmpty);
    });

    test(
      'a refused scan (daily limit) resets and returns the message',
      () async {
        foods.scanResult = const Failure(
          "You've used today's 30 scans. Try again tomorrow.",
        );
        expect(
          await notifier().scan(photo, 'image/jpeg'),
          contains('30 scans'),
        );
        expect(container.read(scanControllerProvider).photo, isNull);
        expect(today.logged, isEmpty);
      },
    );

    test('Log all writes ai_scan logs to the chosen meal', () async {
      foods.scanResult = const Success([_dal]);
      await notifier().scan(photo, 'image/jpeg');
      notifier().changeGrams('a', 0); // skipped rows are not logged
      notifier().addMissedItem();
      final result = await notifier().logAll(MealType.lunch);
      expect(result, (logged: true, message: 'Logged to Lunch'));
      expect(today.logged, hasLength(1));
      final log = today.logged.single;
      expect(log.meal, MealType.lunch);
      expect(log.source, 'ai_scan');
      expect(log.photoPath, isNull);
      expect(foods.uploads, 0); // photo stays on the phone unless attached
    });

    test('an attached photo is uploaded and linked on every log', () async {
      foods.scanResult = const Success([_dal]);
      await notifier().scan(photo, 'image/jpeg');
      notifier()
        ..addMissedItem()
        ..setAttachPhoto(attach: true);
      final result = await notifier().logAll(MealType.dinner);
      expect(result.logged, isTrue);
      expect(
        today.logged.map((l) => l.photoPath),
        everyElement('uid/photo.jpg'),
      );
      expect(today.logged.first.foodId, 'food-dal');
    });

    test('a failed upload still logs the meal, without the photo', () async {
      foods
        ..scanResult = const Success([_dal])
        ..uploadResult = const Failure('Network error. Try again.');
      await notifier().scan(photo, 'image/jpeg');
      notifier().setAttachPhoto(attach: true);
      final result = await notifier().logAll(MealType.dinner);
      expect(result.logged, isTrue);
      expect(result.message, contains('without the photo'));
      expect(today.logged.single.photoPath, isNull);
    });

    test('nothing to log when every row is 0 g', () async {
      foods.scanResult = const Success([_dal]);
      await notifier().scan(photo, 'image/jpeg');
      notifier().changeGrams('a', 0);
      expect(await notifier().logAll(MealType.dinner), (
        logged: false,
        message: 'Nothing to log',
      ));
      expect(today.logged, isEmpty);
    });
  });

  test('Drift v1 -> v2 keeps old logs and adds photo_path', () async {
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
              synced INTEGER NOT NULL DEFAULT 0, PRIMARY KEY (client_id))''')
          ..execute('''
            CREATE TABLE local_water_logs (
              user_id TEXT NOT NULL, log_date TEXT NOT NULL,
              glasses INTEGER NOT NULL, synced INTEGER NOT NULL DEFAULT 0,
              PRIMARY KEY (user_id, log_date))''')
          ..execute('''
            INSERT INTO local_food_logs VALUES ('old', 'u1', NULL,
              '2026-12-03', 'lunch', 'Roti', '1 roti', 40, 120, 4, 20, 2,
              'search', 0, 1)''')
          ..execute('PRAGMA user_version = 1'),
      ),
    );
    addTearDown(db.close);
    final old = await db.select(db.localFoodLogs).getSingle();
    expect(old.label, 'Roti');
    expect(old.photoPath, isNull);
    await db
        .into(db.localFoodLogs)
        .insert(
          LocalFoodLogsCompanion.insert(
            clientId: 'new',
            userId: 'u1',
            logDate: '2026-12-04',
            meal: 'dinner',
            label: 'Dal',
            servingLabel: '150 g',
            grams: 150,
            kcal: 174,
            proteinG: 9,
            carbsG: 22,
            fatG: 5,
            source: 'ai_scan',
            photoPath: const Value('u1/p.jpg'),
            createdAt: DateTime(2026, 12, 4),
          ),
        );
    final added = await (db.select(
      db.localFoodLogs,
    )..where((t) => t.clientId.equals('new'))).getSingle();
    expect(added.photoPath, 'u1/p.jpg');
  });
}
