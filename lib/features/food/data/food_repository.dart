import 'dart:convert';
import 'dart:typed_data';

import 'package:fuelcrew/app/env.dart';
import 'package:fuelcrew/core/ids.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/food/data/open_food_facts.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/features/food/domain/scan_item.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'food_repository.g.dart';

abstract class FoodRepository {
  Future<Result<List<FoodItem>>> search({
    required String query,
    required FoodTab tab,
  });

  /// Packaged products from Open Food Facts (not yet in `foods`).
  Future<Result<List<FoodItem>>> searchOpenFoodFacts(String query);

  /// `foods` by barcode, then Open Food Facts (cached into `foods`).
  /// Success(null) means nobody knows this code.
  Future<Result<FoodItem?>> findByBarcode(String barcode);

  /// Saves an Open Food Facts result into `foods` so logs get a real
  /// `food_id`. Foods already stored are returned unchanged.
  Future<Result<FoodItem>> ensureStored(FoodItem food);

  /// Saves a food the user typed in (`source = 'custom'`, crew-visible).
  Future<Result<FoodItem>> createFood(FoodItem food);

  /// Rewrites one of the user's own custom foods. Past logs keep their values.
  Future<Result<FoodItem>> updateFood(FoodItem food);

  /// Deletes one of the user's own custom foods. Past logs stay.
  Future<Result<Unit>> deleteFood(String id);

  /// Stars or unstars a stored food (call [ensureStored] first).
  Future<Result<Unit>> setFavorite(String foodId, {required bool favorite});

  /// Sends a plate photo to the `scan-food` Edge Function. Never logs.
  Future<Result<List<ScanItem>>> scanPhoto(Uint8List image, String mime);

  /// Stores a photo the user chose to attach; returns its object path.
  Future<Result<String>> uploadMealPhoto(Uint8List image, String mime);
}

/// Turns scan-food's `{items: [...]}` (whole-portion values) into review rows
/// (per-100 g values, which the sheet rescales as the grams change).
List<ScanItem> scanItemsFromJson(Object? data) {
  final items = data is Map ? data['items'] : null;
  if (items is! List) {
    return const [];
  }
  double n(Object? value) => value is num ? value.toDouble() : 0;
  return [
    for (final item in items.whereType<Map<dynamic, dynamic>>())
      if (item['name'] case final String name when name.isNotEmpty)
        if (n(item['grams']) case final grams when grams > 0)
          ScanItem(
            id: newId(),
            name: name,
            grams: grams,
            kcalPer100g: n(item['kcal']) / grams * 100,
            proteinPer100g: n(item['protein_g']) / grams * 100,
            carbsPer100g: n(item['carbs_g']) / grams * 100,
            fatPer100g: n(item['fat_g']) / grams * 100,
            confidence: item['confidence'] == 'high'
                ? ScanConfidence.high
                : ScanConfidence.checkPortion,
            foodId: item['food_id'] as String?,
          ),
  ];
}

/// Turns free text into a prefix tsquery: "paneer bh" -> "paneer:* & bh:*".
/// Only letters, marks and digits survive, so input cannot break the syntax.
/// Returns null when nothing searchable is left.
String? prefixTsQuery(String input) {
  final words = input
      .toLowerCase()
      .split(RegExp(r'[^\p{L}\p{M}\p{N}]+', unicode: true))
      .where((word) => word.isNotEmpty);
  return words.isEmpty ? null : words.map((word) => '$word:*').join(' & ');
}

final class FixtureFoodRepository implements FoodRepository {
  const FixtureFoodRepository();

  static const paneerServings = [
    ServingOption(label: '150 g', grams: 150),
    ServingOption(label: '1 katori', grams: 180),
    ServingOption(label: '1 plate', grams: 250),
  ];

  static const catalog = [
    FoodItem(
      id: 'food-paneer-bhurji',
      name: 'Paneer bhurji',
      subtitle: 'Common foods',
      kcalPer100g: 260,
      proteinPer100g: 14,
      carbsPer100g: 5,
      fatPer100g: 18,
      servings: paneerServings,
      recent: true,
      favorite: true,
    ),
    FoodItem(
      id: 'food-paneer-tikka',
      name: 'Paneer tikka',
      subtitle: 'Crew food · added by Arjun',
      kcalPer100g: 230,
      proteinPer100g: 18,
      carbsPer100g: 6,
      fatPer100g: 14,
      servings: paneerServings,
      recent: true,
      source: 'custom',
    ),
    FoodItem(
      id: 'food-amul-paneer',
      name: 'Amul Malai Paneer',
      brand: 'Amul',
      barcode: '8901262180016',
      subtitle: 'Packaged · Open Food Facts',
      kcalPer100g: 289,
      proteinPer100g: 14,
      carbsPer100g: 4,
      fatPer100g: 24,
      servings: paneerServings,
      source: 'off',
    ),
    FoodItem(
      id: 'food-palak-paneer',
      name: 'Palak paneer',
      subtitle: 'Common foods',
      kcalPer100g: 165,
      proteinPer100g: 8,
      carbsPer100g: 7,
      fatPer100g: 12,
      servings: paneerServings,
      favorite: true,
    ),
    FoodItem(
      id: 'food-roti',
      name: 'Roti',
      subtitle: 'Common foods',
      kcalPer100g: 300,
      proteinPer100g: 10,
      carbsPer100g: 52,
      fatPer100g: 4,
      servings: [
        ServingOption(label: '1 roti', grams: 40),
        ServingOption(label: '2 rotis', grams: 80),
        ServingOption(label: '3 pcs', grams: 120),
      ],
      recent: true,
    ),
    FoodItem(
      id: 'food-dal',
      name: 'Dal tadka',
      subtitle: 'Common foods',
      kcalPer100g: 83,
      proteinPer100g: 8,
      carbsPer100g: 13,
      fatPer100g: 3,
      servings: [
        ServingOption(label: '1 katori', grams: 180),
        ServingOption(label: '1 bowl', grams: 250),
      ],
      favorite: true,
    ),
    FoodItem(
      id: 'food-oats',
      name: 'Masala oats',
      subtitle: 'Common foods',
      kcalPer100g: 124,
      proteinPer100g: 6,
      carbsPer100g: 20,
      fatPer100g: 2,
      servings: [ServingOption(label: '1 bowl', grams: 250)],
      recent: true,
    ),
  ];

  @override
  Future<Result<List<FoodItem>>> search({
    required String query,
    required FoodTab tab,
  }) async {
    final needle = query.trim().toLowerCase();
    final foods = catalog.where((food) {
      final matchesTab = switch (tab) {
        FoodTab.all => true,
        FoodTab.recents => food.recent,
        FoodTab.favorites => food.favorite,
      };
      final brand = food.brand ?? '';
      final matchesQuery =
          needle.isEmpty ||
          food.name.toLowerCase().contains(needle) ||
          brand.toLowerCase().contains(needle);
      return matchesTab && matchesQuery;
    }).toList();
    return Success(foods);
  }

  @override
  Future<Result<List<FoodItem>>> searchOpenFoodFacts(String query) async =>
      const Success([]);

  @override
  Future<Result<FoodItem?>> findByBarcode(String barcode) async {
    for (final food in catalog) {
      if (food.barcode == barcode) {
        return Success(food);
      }
    }
    return const Success(null);
  }

  @override
  Future<Result<FoodItem>> ensureStored(FoodItem food) async => Success(food);

  @override
  Future<Result<FoodItem>> createFood(FoodItem food) async =>
      Success(food.copyWith(mine: true));

  @override
  Future<Result<FoodItem>> updateFood(FoodItem food) async => Success(food);

  @override
  Future<Result<Unit>> deleteFood(String id) async => const Success(unit);

  @override
  Future<Result<Unit>> setFavorite(
    String foodId, {
    required bool favorite,
  }) async => const Success(unit);

  @override
  Future<Result<List<ScanItem>>> scanPhoto(
    Uint8List image,
    String mime,
  ) async => const Success(samplePlate);

  @override
  Future<Result<String>> uploadMealPhoto(Uint8List image, String mime) async =>
      const Failure('Photos are saved only when signed in');

  static const samplePlate = [
    ScanItem(
      id: 'scan-biryani',
      name: 'Chicken biryani',
      grams: 250,
      kcalPer100g: 180,
      proteinPer100g: 9.6,
      carbsPer100g: 22,
      fatPer100g: 5.6,
      confidence: ScanConfidence.high,
    ),
    ScanItem(
      id: 'scan-raita',
      name: 'Raita',
      grams: 100,
      kcalPer100g: 60,
      proteinPer100g: 3,
      carbsPer100g: 5,
      fatPer100g: 4,
      confidence: ScanConfidence.high,
    ),
    ScanItem(
      id: 'scan-salan',
      name: 'Salan (gravy)',
      grams: 80,
      kcalPer100g: 150,
      proteinPer100g: 6.25,
      carbsPer100g: 15,
      fatPer100g: 5,
      confidence: ScanConfidence.checkPortion,
    ),
  ];
}

final class SupabaseFoodRepository implements FoodRepository {
  SupabaseFoodRepository(this._client, {OpenFoodFacts? off})
    : _off = off ?? OpenFoodFacts();

  final SupabaseClient _client;
  final OpenFoodFacts _off;

  /// OFF search is rate-limited; repeat queries in a session hit this.
  final _offCache = <String, List<FoodItem>>{};

  @override
  Future<Result<List<FoodItem>>> search({
    required String query,
    required FoodTab tab,
  }) async {
    try {
      if (tab != FoodTab.all) {
        return Success(_filterByName(await _listTab(tab), query));
      }
      var request = _client.from('foods').select(_columns);
      if (prefixTsQuery(query) case final tsQuery?) {
        request = request.textSearch('search', tsQuery, config: 'simple');
      }
      final rows = await request.order('name', ascending: true).limit(50);
      final starred = await _favoriteIds();
      return Success([
        for (final row in rows)
          _toFood(row).copyWith(favorite: starred.contains(row['id'])),
      ]);
    } on PostgrestException catch (e) {
      return Failure(e.message);
    } on Exception {
      return const Failure('Network error. Try again.');
    }
  }

  static const _columns =
      'id, name, brand, barcode, kcal_100g, protein_100g, carbs_100g, '
      'fat_100g, servings, source, created_by';

  @override
  Future<Result<List<FoodItem>>> searchOpenFoodFacts(String query) async {
    final key = query.trim().toLowerCase();
    if (_offCache[key] case final cached?) {
      return Success(cached);
    }
    try {
      return Success(_offCache[key] = await _off.search(key));
    } on Exception {
      return const Failure("Couldn't reach Open Food Facts");
    }
  }

  @override
  Future<Result<FoodItem?>> findByBarcode(String barcode) async {
    final code = barcode.trim();
    if (!RegExp(r'^\d{6,14}$').hasMatch(code)) {
      return const Success(null); // not a retail barcode (EAN/UPC)
    }
    try {
      final row = await _client
          .from('foods')
          .select(_columns)
          .eq('barcode', code)
          .maybeSingle();
      if (row != null) {
        return Success(_toFood(row));
      }
    } on PostgrestException catch (e) {
      return Failure(e.message);
    } on Exception {
      return const Failure('Network error. Try again.');
    }
    final FoodItem? product;
    try {
      product = await _off.product(code);
    } on Exception {
      return const Failure("Couldn't reach Open Food Facts");
    }
    if (product == null) {
      return const Success(null);
    }
    return switch (await ensureStored(product)) {
      Success(:final value) => Success(value),
      Failure(:final message) => Failure(message),
    };
  }

  @override
  Future<Result<FoodItem>> ensureStored(FoodItem food) async {
    if (food.source != 'off' || !food.id.startsWith('off:')) {
      return Success(food);
    }
    try {
      final row = await _client
          .from('foods')
          .insert({
            'name': food.name,
            'brand': food.brand,
            'barcode': food.barcode,
            'kcal_100g': food.kcalPer100g,
            'protein_100g': food.proteinPer100g,
            'carbs_100g': food.carbsPer100g,
            'fat_100g': food.fatPer100g,
            'servings': [for (final s in food.servings) s.toJson()],
            'source': 'off',
          })
          .select(_columns)
          .single();
      return Success(_toFood(row));
    } on PostgrestException catch (e) {
      // Someone cached this barcode first: use their row.
      if (e.code == '23505' && food.barcode != null) {
        try {
          final row = await _client
              .from('foods')
              .select(_columns)
              .eq('barcode', food.barcode!)
              .single();
          return Success(_toFood(row));
        } on Exception {
          return const Failure('Network error. Try again.');
        }
      }
      return Failure(e.message);
    } on Exception {
      return const Failure('Network error. Try again.');
    }
  }

  @override
  Future<Result<FoodItem>> createFood(FoodItem food) => _saveCustom(
    (values) => _client.from('foods').insert({...values, 'source': 'custom'}),
    food,
  );

  @override
  Future<Result<FoodItem>> updateFood(FoodItem food) => _saveCustom(
    (values) => _client.from('foods').update(values).eq('id', food.id),
    food,
  );

  Future<Result<FoodItem>> _saveCustom(
    PostgrestFilterBuilder<dynamic> Function(Map<String, Object?>) write,
    FoodItem food,
  ) async {
    try {
      final row = await write({
        'name': food.name,
        'kcal_100g': food.kcalPer100g,
        'protein_100g': food.proteinPer100g,
        'carbs_100g': food.carbsPer100g,
        'fat_100g': food.fatPer100g,
        'servings': [for (final s in food.servings) s.toJson()],
      }).select(_columns).single();
      return Success(_toFood(row));
    } on PostgrestException catch (e) {
      // RLS hides other people's foods, so an update finds no row.
      return Failure(
        e.code == 'PGRST116' ? 'You can only edit foods you made' : e.message,
      );
    } on Exception {
      return const Failure("Couldn't save the food. Check your connection.");
    }
  }

  @override
  Future<Result<Unit>> deleteFood(String id) async {
    try {
      final rows = await _client
          .from('foods')
          .delete()
          .eq('id', id)
          .select('id');
      return rows.isEmpty
          ? const Failure('You can only delete foods you made')
          : const Success(unit);
    } on PostgrestException catch (e) {
      return Failure(e.message);
    } on Exception {
      return const Failure("Couldn't delete the food. Check your connection.");
    }
  }

  /// Recents (latest logged first) or favorites (latest starred first).
  Future<List<FoodItem>> _listTab(FoodTab tab) async {
    if (tab == FoodTab.recents) {
      final rows = await _client.rpc<List<dynamic>>('recent_foods');
      final starred = await _favoriteIds();
      return [
        for (final row in rows.cast<Map<String, dynamic>>())
          _toFood(row)
              .copyWith(recent: true, favorite: starred.contains(row['id'])),
      ];
    }
    final rows = await _client
        .from('favorites')
        .select('foods($_columns)')
        .order('created_at');
    return [
      for (final row in rows)
        if (row['foods'] case final Map<String, dynamic> food)
          _toFood(food).copyWith(favorite: true),
    ];
  }

  /// RLS returns only the caller's favorites.
  Future<Set<String>> _favoriteIds() async {
    final rows = await _client.from('favorites').select('food_id');
    return {for (final row in rows) row['food_id'] as String};
  }

  @override
  Future<Result<Unit>> setFavorite(
    String foodId, {
    required bool favorite,
  }) async {
    try {
      if (favorite) {
        await _client.from('favorites').upsert({
          'food_id': foodId,
        }, ignoreDuplicates: true);
      } else {
        await _client.from('favorites').delete().eq('food_id', foodId);
      }
      return const Success(unit);
    } on PostgrestException catch (e) {
      return Failure(e.message);
    } on Exception {
      return const Failure("Couldn't update favorites. Check your connection.");
    }
  }

  /// Recents and favorites are short lists, so filter them on the phone.
  static List<FoodItem> _filterByName(List<FoodItem> foods, String query) {
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) {
      return foods;
    }
    return [
      for (final food in foods)
        if ('${food.name} ${food.brand ?? ''}'.toLowerCase().contains(needle))
          food,
    ];
  }

  @override
  Future<Result<List<ScanItem>>> scanPhoto(Uint8List image, String mime) async {
    try {
      final res = await _client.functions.invoke(
        'scan-food',
        body: {'image': base64Encode(image), 'mime': mime},
      );
      return Success(scanItemsFromJson(res.data));
    } on FunctionException catch (e) {
      // The function answers {error: "..."}, e.g. the 30-a-day limit (429).
      final details = e.details;
      final message = details is Map ? details['error'] : null;
      return Failure(
        message is String ? message : "Couldn't read that photo. Try again.",
      );
    } on Exception {
      return const Failure('Network error. Try again.');
    }
  }

  @override
  Future<Result<String>> uploadMealPhoto(Uint8List image, String mime) async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) {
      return const Failure('Sign in to save photos');
    }
    final ext = mime == 'image/png' ? 'png' : 'jpg';
    final path = '$uid/${newId()}.$ext';
    try {
      await _client.storage
          .from('meal-photos')
          .uploadBinary(
            path,
            image,
            fileOptions: FileOptions(contentType: mime),
          );
      return Success(path);
    } on StorageException catch (e) {
      return Failure(e.message);
    } on Exception {
      return const Failure('Network error. Try again.');
    }
  }

  FoodItem _toFood(Map<String, dynamic> row) {
    final source = row['source'] as String;
    final mine =
        source == 'custom' && row['created_by'] == _client.auth.currentUser?.id;
    return FoodItem(
      id: row['id'] as String,
      name: row['name'] as String,
      brand: row['brand'] as String?,
      barcode: row['barcode'] as String?,
      subtitle: switch (source) {
        'off' => 'Packaged · Open Food Facts',
        'custom' => mine ? 'Your food' : 'Crew food',
        _ => 'Common foods',
      },
      kcalPer100g: (row['kcal_100g'] as num).toDouble(),
      proteinPer100g: (row['protein_100g'] as num).toDouble(),
      carbsPer100g: (row['carbs_100g'] as num).toDouble(),
      fatPer100g: (row['fat_100g'] as num).toDouble(),
      servings: [
        for (final serving in row['servings'] as List<dynamic>)
          ServingOption.fromJson(serving as Map<String, Object?>),
      ],
      source: source,
      mine: mine,
    );
  }
}

@Riverpod(keepAlive: true)
FoodRepository foodRepository(Ref ref) => Env.hasSupabase
    ? SupabaseFoodRepository(Supabase.instance.client)
    : const FixtureFoodRepository();
