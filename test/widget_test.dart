import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/app/theme/app_theme.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/today/data/today_repository.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:fuelcrew/features/today/presentation/today_screen.dart';

/// A day with no logs whose previous days are [recent] kcal.
final class _RecentDays implements TodayRepository {
  _RecentDays(this.recent);

  final List<double?> recent;

  @override
  Stream<TodayData> watchDay(DateTime day) => Stream.value(
    TodayData(
      date: day,
      streakDays: 3,
      waterGlasses: 0,
      waterGoal: waterGoal,
      logs: const [],
      recentDaysKcal: recent,
    ),
  );

  @override
  Future<Result<Unit>> addLogs(List<FoodLog> logs) async => const Success(unit);

  @override
  Future<Result<Unit>> updateLog(FoodLog log) async => const Success(unit);

  @override
  Future<Result<Unit>> deleteLog(FoodLog log) async => const Success(unit);

  @override
  Future<Result<Unit>> setWater(DateTime day, int glasses) async =>
      const Success(unit);
}

Future<void> _pumpToday(WidgetTester tester, {TodayRepository? today}) async {
  tester.view.physicalSize = const Size(400, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        if (today != null) todayRepositoryProvider.overrideWithValue(today),
      ],
      child: MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: MaterialApp(
          theme: AppTheme.dark(useNetworkFonts: false),
          home: const Scaffold(body: TodayScreen()),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle(); // profile loads asynchronously
}

void main() {
  testWidgets('Today shows the fixture day', (tester) async {
    await _pumpToday(tester);

    expect(find.text('780'), findsOneWidget);
    expect(find.text('Running low for 3 days'), findsNothing);
    expect(find.textContaining('Masala oats'), findsOneWidget);
    expect(find.textContaining('Boiled eggs'), findsOneWidget);
    expect(find.textContaining('Paneer bhurji'), findsOneWidget);
    expect(find.textContaining('Dal tadka'), findsOneWidget);
  });

  // Fixture profile BMR is 1,702 kcal.
  testWidgets('three logged days under BMR show the amber note', (
    tester,
  ) async {
    await _pumpToday(tester, today: _RecentDays([1200, 1500, 1100]));
    expect(find.text('Running low for 3 days'), findsOneWidget);
  });

  testWidgets('an unlogged day hides the note', (tester) async {
    await _pumpToday(tester, today: _RecentDays([1200, null, 1100]));
    expect(find.text('Running low for 3 days'), findsNothing);
  });
}
