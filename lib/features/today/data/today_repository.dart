import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'today_repository.g.dart';

abstract class TodayRepository {
  TodayData initial();
}

final class FixtureTodayRepository implements TodayRepository {
  const FixtureTodayRepository();

  static final DateTime _date = DateTime(2026, 12, 4);

  @override
  TodayData initial() {
    return TodayData(
      date: _date,
      streakDays: 12,
      waterGlasses: 5,
      waterGoal: 8,
      logs: [
        FoodLog(
          id: 'log-oats',
          clientId: '3f1c0a2e-7b64-4d1a-9e2f-6c8b0d4a11a1',
          logDate: _date,
          meal: MealType.breakfast,
          label: 'Masala oats',
          servingLabel: '1 bowl',
          grams: 250,
          kcal: 310,
          proteinG: 16,
          carbsG: 50,
          fatG: 6,
          source: 'search',
        ),
        FoodLog(
          id: 'log-eggs',
          clientId: '8a2d6c41-1f90-4b77-a3e5-2d9c7b10e442',
          logDate: _date,
          meal: MealType.breakfast,
          label: 'Boiled eggs',
          servingLabel: '3 pcs',
          grams: 150,
          kcal: 210,
          proteinG: 19,
          carbsG: 1,
          fatG: 8,
          source: 'search',
        ),
        FoodLog(
          id: 'log-roti',
          clientId: 'b71e9a03-55c2-4f18-8d66-0a4e3c9b7721',
          logDate: _date,
          meal: MealType.lunch,
          label: 'Roti',
          servingLabel: '3 pcs',
          grams: 120,
          kcal: 360,
          proteinG: 12,
          carbsG: 62,
          fatG: 4,
          source: 'search',
        ),
        FoodLog(
          id: 'log-paneer',
          clientId: 'c04f2b88-6e11-4a9d-91c3-7f5a2e8d3340',
          logDate: _date,
          meal: MealType.lunch,
          label: 'Paneer bhurji',
          servingLabel: '150 g',
          grams: 150,
          kcal: 390,
          proteinG: 40,
          carbsG: 6,
          fatG: 16,
          source: 'search',
        ),
        FoodLog(
          id: 'log-dal',
          clientId: 'd9e83a17-2c44-4b60-a851-1f6d0c5e9982',
          logDate: _date,
          meal: MealType.lunch,
          label: 'Dal tadka',
          servingLabel: '1 katori',
          grams: 180,
          kcal: 150,
          proteinG: 14,
          carbsG: 23,
          fatG: 6,
          source: 'search',
        ),
      ],
    );
  }
}

/// Fixture seam. Claude Code replaces this body with Supabase + Drift.
@Riverpod(keepAlive: true)
TodayRepository todayRepository(Ref ref) => const FixtureTodayRepository();
