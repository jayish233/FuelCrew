import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/features/food/domain/scan_item.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'food_repository.g.dart';

abstract class FoodRepository {
  Result<List<FoodItem>> search({required String query, required FoodTab tab});

  List<ScanItem> sampleScan();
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
      subtitle: 'Indian staples',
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
      subtitle: 'Indian staples',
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
      subtitle: 'Indian staples',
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
      subtitle: 'Indian staples',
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
      subtitle: 'Indian staples',
      kcalPer100g: 124,
      proteinPer100g: 6,
      carbsPer100g: 20,
      fatPer100g: 2,
      servings: [ServingOption(label: '1 bowl', grams: 250)],
      recent: true,
    ),
  ];

  @override
  Result<List<FoodItem>> search({required String query, required FoodTab tab}) {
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
  List<ScanItem> sampleScan() {
    return const [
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
}

/// Fixture seam. Claude Code replaces this body with Supabase, OFF, and scan.
@Riverpod(keepAlive: true)
FoodRepository foodRepository(Ref ref) => const FixtureFoodRepository();
