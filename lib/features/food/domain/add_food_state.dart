import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';

part 'add_food_state.freezed.dart';

@freezed
abstract class AddFoodState with _$AddFoodState {
  const factory AddFoodState({
    required MealType meal,
    required String query,
    required FoodTab tab,
    required List<FoodItem> foods,
    required String? selectedId,
    required String servingLabel,

    /// Last search failure, shown as a toast by the sheet.
    String? error,

    /// The food found by the barcode scanner, so its log gets `barcode`.
    String? scannedFoodId,
  }) = _AddFoodState;
}
