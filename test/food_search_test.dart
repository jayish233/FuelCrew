import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/food/data/food_repository.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/features/food/domain/scan_item.dart';
import 'package:fuelcrew/features/food/presentation/add_food_controller.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';

/// Each search waits until the test completes it, so order can be forced.
final class _ManualFoods implements FoodRepository {
  final pending = <String, Completer<Result<List<FoodItem>>>>{};
  final offPending = <String, Completer<Result<List<FoodItem>>>>{};
  final barcodes = <String, FoodItem>{};
  final offQueries = <String>[];

  @override
  Future<Result<List<FoodItem>>> searchOpenFoodFacts(String query) {
    offQueries.add(query);
    return (offPending[query] = Completer()).future;
  }

  @override
  Future<Result<FoodItem?>> findByBarcode(String barcode) async =>
      Success(barcodes[barcode]);

  @override
  Future<Result<Unit>> setFavorite(
    String foodId, {
    required bool favorite,
  }) async {
    if (favoriteFails) {
      return const Failure('Offline');
    }
    favorites[foodId] = favorite;
    return const Success(unit);
  }

  final favorites = <String, bool>{};
  bool favoriteFails = false;

  @override
  Future<Result<FoodItem>> ensureStored(FoodItem food) async => Success(food);

  /// The server assigns the id; null fails like an offline insert.
  String? createdId = 'db-id';

  @override
  Future<Result<FoodItem>> createFood(FoodItem food) async => createdId == null
      ? const Failure('Offline')
      : Success(food.copyWith(id: createdId!));

  @override
  Future<Result<FoodItem>> updateFood(FoodItem food) async =>
      createdId == null ? const Failure('Offline') : Success(food);

  @override
  Future<Result<Unit>> deleteFood(String id) async =>
      createdId == null ? const Failure('Offline') : const Success(unit);

  @override
  Future<Result<List<FoodItem>>> search({
    required String query,
    required FoodTab tab,
  }) => (pending[query] = Completer()).future;

  void answer(String query, Result<List<FoodItem>> result) =>
      pending[query]!.complete(result);

  @override
  Future<Result<List<ScanItem>>> scanPhoto(Uint8List image, String mime) =>
      throw UnimplementedError();

  @override
  Future<Result<String>> uploadMealPhoto(Uint8List image, String mime) =>
      throw UnimplementedError();
}

FoodItem _food(String name, {String? barcode}) => FoodItem(
  id: name,
  name: name,
  barcode: barcode,
  kcalPer100g: 100,
  proteinPer100g: 1,
  carbsPer100g: 1,
  fatPer100g: 1,
);

void main() {
  group('prefixTsQuery', () {
    test('prefix-matches every word', () {
      expect(prefixTsQuery('paneer'), 'paneer:*');
      expect(prefixTsQuery('  Paneer  BH '), 'paneer:* & bh:*');
    });

    test('strips tsquery syntax and punctuation', () {
      expect(prefixTsQuery("dal' | !rice & (x):*"), 'dal:* & rice:* & x:*');
      expect(prefixTsQuery('curd (dahi)'), 'curd:* & dahi:*');
    });

    test('keeps non-Latin words whole', () {
      expect(prefixTsQuery('पनीर'), 'पनीर:*');
    });

    test('returns null when nothing is searchable', () {
      expect(prefixTsQuery(''), isNull);
      expect(prefixTsQuery(' ;:*& '), isNull);
    });
  });

  group('AddFoodController search', () {
    late _ManualFoods repo;
    late ProviderContainer container;
    final provider = addFoodControllerProvider(MealType.dinner);

    setUp(() {
      AddFoodController.offDelay = Duration.zero;
      repo = _ManualFoods();
      container = ProviderContainer(
        overrides: [foodRepositoryProvider.overrideWithValue(repo)],
      )..listen(provider, (_, _) {});
    });

    tearDown(() => container.dispose());

    test('starts empty and lists foods for the empty query', () async {
      expect(container.read(provider).query, '');
      repo.answer('', Success([_food('Roti'), _food('Dal tadka')]));
      await pumpEventQueue();

      expect(container.read(provider).foods.map((f) => f.name), [
        'Roti',
        'Dal tadka',
      ]);
      expect(container.read(provider).selectedId, 'Roti');
    });

    test('star saves at once; a failure puts it back', () async {
      repo.answer('', Success([_food('Roti'), _food('Dal tadka')]));
      await pumpEventQueue();
      final notifier = container.read(provider.notifier);
      bool starred(String id) =>
          container.read(provider).foods.firstWhere((f) => f.id == id).favorite;

      expect(await notifier.toggleFavorite('Roti'), isNull);
      expect(starred('Roti'), isTrue);
      expect(repo.favorites['Roti'], isTrue);

      repo.favoriteFails = true;
      expect(await notifier.toggleFavorite('Roti'), 'Offline');
      expect(starred('Roti'), isTrue);
      expect(repo.favorites['Roti'], isTrue);
    });

    test(
      'a created food is selected on top, even over a slow search',
      () async {
        repo.answer('', Success([_food('Roti')]));
        await pumpEventQueue();
        final notifier = container.read(provider.notifier)..setQuery('kosh');
        final koshari = _food('Koshari').copyWith(
          servings: const [ServingOption(label: '1 plate', grams: 350)],
        );

        expect(await notifier.createFood(koshari), isNull);
        repo.answer('kosh', const Success([])); // older search lands late
        await pumpEventQueue();

        final state = container.read(provider);
        expect(state.foods.first.name, 'Koshari');
        expect(state.selectedId, 'db-id');
        expect(state.servingLabel, '1 plate');

        repo.createdId = null;
        expect(await notifier.createFood(koshari), 'Offline');
      },
    );

    test('editing keeps the star; deleting moves the selection on', () async {
      repo.answer('', Success([_food('Koshari'), _food('Ful')]));
      await pumpEventQueue();
      final notifier = container.read(provider.notifier);
      await notifier.toggleFavorite('Koshari');

      final edited = _food('Koshari').copyWith(name: 'Koshari (big)');
      expect(await notifier.updateFood(edited), isNull);
      final first = container.read(provider).foods.first;
      expect([first.name, first.favorite], ['Koshari (big)', true]);

      expect(await notifier.deleteFood('Koshari'), isNull);
      expect(container.read(provider).foods.map((f) => f.name), ['Ful']);
      expect(container.read(provider).selectedId, 'Ful');

      repo.createdId = null;
      expect(await notifier.deleteFood('Ful'), 'Offline');
      expect(container.read(provider).foods, hasLength(1));
    });

    test('a slow older search cannot overwrite a newer one', () async {
      container.read(provider.notifier)
        ..setQuery('pa')
        ..setQuery('paneer');
      repo.answer('paneer', Success([_food('Paneer bhurji')]));
      await pumpEventQueue();
      repo.answer('pa', Success([_food('Palak paneer'), _food('Pav')]));
      await pumpEventQueue();

      expect(container.read(provider).foods.single.name, 'Paneer bhurji');
    });

    test('a failed search keeps the list and reports the error', () async {
      repo.answer('', Success([_food('Roti')]));
      await pumpEventQueue();
      container.read(provider.notifier).setQuery('ro');
      repo.answer('ro', const Failure('Network error. Try again.'));
      await pumpEventQueue();

      expect(container.read(provider).error, 'Network error. Try again.');
      expect(container.read(provider).foods.single.name, 'Roti');

      container.read(provider.notifier).setQuery('rot');
      repo.answer('rot', Success([_food('Roti')]));
      await pumpEventQueue();
      expect(container.read(provider).error, isNull);
    });
  });

  group('Open Food Facts fallback and barcode', () {
    late _ManualFoods repo;
    late ProviderContainer container;
    final provider = addFoodControllerProvider(MealType.lunch);

    setUp(() async {
      AddFoodController.offDelay = Duration.zero;
      repo = _ManualFoods();
      container = ProviderContainer(
        overrides: [foodRepositoryProvider.overrideWithValue(repo)],
      )..listen(provider, (_, _) {});
      repo.answer('', const Success([]));
      await pumpEventQueue();
    });

    tearDown(() => container.dispose());

    List<String> names() => [
      for (final f in container.read(provider).foods) f.name,
    ];

    test(
      'fewer than 5 own hits: packaged results follow ours, no dupes',
      () async {
        container.read(provider.notifier).setQuery('paneer');
        repo.answer(
          'paneer',
          Success([_food('Paneer bhurji', barcode: '111')]),
        );
        await pumpEventQueue();
        expect(names(), ['Paneer bhurji']); // ours show before OFF answers

        repo.offPending['paneer']!.complete(
          Success([
            _food('Amul Malai Paneer', barcode: '8901262180016'),
            _food('Same pack again', barcode: '111'),
          ]),
        );
        await pumpEventQueue();
        expect(names(), ['Paneer bhurji', 'Amul Malai Paneer']);
      },
    );

    test('no Open Food Facts call for short queries or 5+ own hits', () async {
      container.read(provider.notifier).setQuery('pa');
      repo.answer('pa', Success([_food('Palak paneer')]));
      await pumpEventQueue();

      container.read(provider.notifier).setQuery('dal');
      repo.answer(
        'dal',
        Success([for (var i = 0; i < 5; i++) _food('Dal $i')]),
      );
      await pumpEventQueue();

      expect(repo.offQueries, isEmpty);
    });

    test(
      'an Open Food Facts outage only toasts when nothing matched',
      () async {
        container.read(provider.notifier).setQuery('paneer');
        repo.answer('paneer', Success([_food('Paneer bhurji')]));
        await pumpEventQueue();
        repo.offPending['paneer']!.complete(const Failure('offline'));
        await pumpEventQueue();
        expect(container.read(provider).error, isNull);

        container.read(provider.notifier).setQuery('zzzz');
        repo.answer('zzzz', const Success([]));
        await pumpEventQueue();
        repo.offPending['zzzz']!.complete(const Failure('offline'));
        await pumpEventQueue();
        expect(container.read(provider).error, 'offline');
      },
    );

    test('a scanned barcode selects the food; unknown codes explain', () async {
      final amul = _food('Amul Malai Paneer', barcode: '8901262180016');
      repo.barcodes['8901262180016'] = amul;

      expect(
        await container.read(provider.notifier).lookupBarcode('8901262180016'),
        isNull,
      );
      expect(container.read(provider).selectedId, amul.id);
      expect(container.read(provider).scannedFoodId, amul.id);
      expect(names().first, 'Amul Malai Paneer');

      expect(
        await container.read(provider.notifier).lookupBarcode('000000'),
        'No product found for 000000',
      );
    });
  });
}
