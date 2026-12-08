import 'package:freezed_annotation/freezed_annotation.dart';

part 'food_item.freezed.dart';
part 'food_item.g.dart';

enum FoodTab { all, recents, favorites }

@freezed
abstract class ServingOption with _$ServingOption {
  const factory ServingOption({required String label, required double grams}) =
      _ServingOption;

  factory ServingOption.fromJson(Map<String, Object?> json) =>
      _$ServingOptionFromJson(json);
}

@freezed
abstract class FoodItem with _$FoodItem {
  const factory FoodItem({
    required String id,
    required String name,
    required double kcalPer100g,
    required double proteinPer100g,
    required double carbsPer100g,
    required double fatPer100g,
    String? brand,
    String? subtitle,
    @Default(<ServingOption>[]) List<ServingOption> servings,
    @Default(false) bool recent,
    @Default(false) bool favorite,
    @Default('seed') String source,
    String? barcode,

    /// A custom food the signed-in user made, so they may edit or delete it.
    @Default(false) bool mine,
  }) = _FoodItem;

  factory FoodItem.fromJson(Map<String, Object?> json) =>
      _$FoodItemFromJson(json);
}

ServingOption servingFor(FoodItem food, String label) {
  for (final option in food.servings) {
    if (option.label == label) {
      return option;
    }
  }
  if (food.servings.isEmpty) {
    return const ServingOption(label: '100 g', grams: 100);
  }
  return food.servings.first;
}
