import 'package:freezed_annotation/freezed_annotation.dart';

part 'food_log.freezed.dart';
part 'food_log.g.dart';

enum MealType {
  breakfast('Breakfast'),
  lunch('Lunch'),
  snacks('Snacks'),
  dinner('Dinner');

  const MealType(this.label);

  final String label;
}

@freezed
abstract class FoodLog with _$FoodLog {
  const factory FoodLog({
    required String id,
    required String clientId,
    required DateTime logDate,
    required MealType meal,
    required String label,
    required String servingLabel,
    required double grams,
    required double kcal,
    required double proteinG,
    required double carbsG,
    required double fatG,
    @Default('manual') String source,

    /// The `foods` row this was logged from; null for quick add and AI scan.
    String? foodId,

    /// `meal-photos` object path (`<uid>/<file>`), only if the user attached it.
    String? photoPath,
  }) = _FoodLog;

  factory FoodLog.fromJson(Map<String, Object?> json) =>
      _$FoodLogFromJson(json);
}
