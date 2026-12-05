import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';

part 'today_data.freezed.dart';
part 'today_data.g.dart';

@freezed
abstract class TodayData with _$TodayData {
  const factory TodayData({
    required DateTime date,
    required int streakDays,
    required int waterGlasses,
    required int waterGoal,
    required List<FoodLog> logs,

    /// kcal of the days before today, yesterday first; null = nothing logged.
    @Default(<double?>[]) List<double?> recentDaysKcal,
  }) = _TodayData;

  factory TodayData.fromJson(Map<String, Object?> json) =>
      _$TodayDataFromJson(json);
}

extension TodayDataTotals on TodayData {
  double get kcalEaten => logs.fold(0, (sum, log) => sum + log.kcal);

  double get proteinEaten => logs.fold(0, (sum, log) => sum + log.proteinG);

  double get carbsEaten => logs.fold(0, (sum, log) => sum + log.carbsG);

  double get fatEaten => logs.fold(0, (sum, log) => sum + log.fatG);

  List<FoodLog> logsFor(MealType meal) {
    return logs.where((log) => log.meal == meal).toList();
  }

  double kcalFor(MealType meal) {
    return logsFor(meal).fold(0, (sum, log) => sum + log.kcal);
  }
}

/// Consecutive logged days ending today, or ending yesterday if today has no
/// log yet (the streak is still alive until the day is over).
int streakDays(Set<String> loggedDays, DateTime today) {
  var day = DateTime(today.year, today.month, today.day);
  if (!loggedDays.contains(isoDay(day))) {
    day = DateTime(day.year, day.month, day.day - 1);
  }
  var streak = 0;
  while (loggedDays.contains(isoDay(day))) {
    streak++;
    day = DateTime(day.year, day.month, day.day - 1);
  }
  return streak;
}
