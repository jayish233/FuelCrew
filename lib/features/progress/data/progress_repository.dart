import 'package:fuelcrew/features/progress/domain/progress_snapshot.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'progress_repository.g.dart';

abstract class ProgressRepository {
  ProgressSnapshot forRange(ProgressRange range);
}

final class FixtureProgressRepository implements ProgressRepository {
  const FixtureProgressRepository();

  @override
  ProgressSnapshot forRange(ProgressRange range) {
    return switch (range) {
      ProgressRange.week => _week,
      ProgressRange.month => _month,
      ProgressRange.all => _all,
    };
  }
}

const _week = ProgressSnapshot(
  adherencePercent: 86,
  avgKcal: 2140,
  avgProtein: 128,
  weightKg: 74.6,
  weightDeltaLabel: '−1.4 kg · 4 wks',
  kcalGoal: 2200,
  weightSeries: [76.2, 76.0, 75.8, 75.4, 75.1, 74.8, 74.4],
  weightAverage: [76.1, 76.0, 75.7, 75.3, 75.0, 74.8, 74.6],
  days: [
    DayBar(label: 'M', kcal: 2000, overGoal: false, isToday: false),
    DayBar(label: 'T', kcal: 2100, overGoal: false, isToday: false),
    DayBar(label: 'W', kcal: 2480, overGoal: true, isToday: false),
    DayBar(label: 'T', kcal: 2050, overGoal: false, isToday: false),
    DayBar(label: 'F', kcal: 1980, overGoal: false, isToday: false),
    DayBar(label: 'S', kcal: 2180, overGoal: false, isToday: false),
    DayBar(label: 'S', kcal: 900, overGoal: false, isToday: true),
  ],
);

const _month = ProgressSnapshot(
  adherencePercent: 81,
  avgKcal: 2080,
  avgProtein: 121,
  weightKg: 75.1,
  weightDeltaLabel: '−0.8 kg · 4 wks',
  kcalGoal: 2200,
  weightSeries: [76.4, 76.1, 75.9, 75.6, 75.4, 75.2, 75.0],
  weightAverage: [76.3, 76.1, 75.8, 75.6, 75.4, 75.2, 75.1],
  days: [
    DayBar(label: 'M', kcal: 1900, overGoal: false, isToday: false),
    DayBar(label: 'T', kcal: 2300, overGoal: true, isToday: false),
    DayBar(label: 'W', kcal: 2010, overGoal: false, isToday: false),
    DayBar(label: 'T', kcal: 1880, overGoal: false, isToday: false),
    DayBar(label: 'F', kcal: 2420, overGoal: true, isToday: false),
    DayBar(label: 'S', kcal: 2100, overGoal: false, isToday: false),
    DayBar(label: 'S', kcal: 1100, overGoal: false, isToday: true),
  ],
);

const _all = ProgressSnapshot(
  adherencePercent: 79,
  avgKcal: 2150,
  avgProtein: 130,
  weightKg: 76,
  weightDeltaLabel: '−2.1 kg · 12 wks',
  kcalGoal: 2200,
  weightSeries: [78.2, 77.6, 77.1, 76.6, 76.2, 75.8, 75.4],
  weightAverage: [78.0, 77.5, 77.0, 76.5, 76.1, 75.7, 76],
  days: [
    DayBar(label: 'M', kcal: 2200, overGoal: false, isToday: false),
    DayBar(label: 'T', kcal: 2150, overGoal: false, isToday: false),
    DayBar(label: 'W', kcal: 2600, overGoal: true, isToday: false),
    DayBar(label: 'T', kcal: 2000, overGoal: false, isToday: false),
    DayBar(label: 'F', kcal: 2070, overGoal: false, isToday: false),
    DayBar(label: 'S', kcal: 2310, overGoal: true, isToday: false),
    DayBar(label: 'S', kcal: 1400, overGoal: false, isToday: true),
  ],
);

/// Fixture seam. Claude Code replaces this body with daily_summaries.
@Riverpod(keepAlive: true)
ProgressRepository progressRepository(Ref ref) {
  return const FixtureProgressRepository();
}
