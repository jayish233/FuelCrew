import 'package:fuelcrew/core/ids.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/features/food/domain/scan_item.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';

FoodLog logFromFood({
  required FoodItem food,
  required ServingOption serving,
  required MealType meal,
  required DateTime date,
  String source = 'search',
}) {
  final amount = amountForGrams(
    grams: serving.grams,
    kcalPer100g: food.kcalPer100g,
    proteinPer100g: food.proteinPer100g,
    carbsPer100g: food.carbsPer100g,
    fatPer100g: food.fatPer100g,
  );
  return FoodLog(
    id: newId(),
    clientId: newId(),
    logDate: date,
    meal: meal,
    label: food.name,
    servingLabel: serving.label,
    grams: serving.grams,
    kcal: amount.kcal,
    proteinG: amount.proteinG,
    carbsG: amount.carbsG,
    fatG: amount.fatG,
    source: source,
    foodId: food.id,
  );
}

FoodLog logFromScan({
  required ScanItem item,
  required MealType meal,
  required DateTime date,
  String? photoPath,
}) {
  final amount = amountForGrams(
    grams: item.grams,
    kcalPer100g: item.kcalPer100g,
    proteinPer100g: item.proteinPer100g,
    carbsPer100g: item.carbsPer100g,
    fatPer100g: item.fatPer100g,
  );
  return FoodLog(
    id: newId(),
    clientId: newId(),
    logDate: date,
    meal: meal,
    label: item.name,
    servingLabel: '${item.grams.round()} g',
    grams: item.grams,
    kcal: amount.kcal,
    proteinG: amount.proteinG,
    carbsG: amount.carbsG,
    fatG: amount.fatG,
    source: 'ai_scan',
    foodId: item.foodId,
    photoPath: photoPath,
  );
}

FoodLog logFromQuickAdd({
  required String label,
  required double kcal,
  required MealType meal,
  required DateTime date,
}) {
  return FoodLog(
    id: newId(),
    clientId: newId(),
    logDate: date,
    meal: meal,
    label: label,
    servingLabel: 'quick add',
    grams: 0,
    kcal: kcal,
    proteinG: 0,
    carbsG: 0,
    fatG: 0,
    source: 'quick_add',
  );
}

/// Copies an earlier meal onto [date] as new logs: fresh ids so each copy
/// syncs as its own row; the photo stays with the original meal.
List<FoodLog> repeatLogs(List<FoodLog> logs, DateTime date) => [
  for (final log in logs)
    log.copyWith(
      id: newId(),
      clientId: newId(),
      logDate: date,
      photoPath: null,
    ),
];
