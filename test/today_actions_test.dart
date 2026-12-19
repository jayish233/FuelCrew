import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/app/theme/app_theme.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/core/widgets/app_input.dart';
import 'package:fuelcrew/features/today/data/today_repository.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:fuelcrew/features/today/presentation/today_screen.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Today holds one lunch log; earlier days are empty. Records every call.
final class _DayRepo implements TodayRepository {
  _DayRepo() : today = dateOnly(DateTime.now());

  final DateTime today;
  final watched = <String>[];
  final updated = <FoodLog>[];
  final deleted = <FoodLog>[];

  FoodLog get lunch => FoodLog(
    id: 'log-paneer',
    clientId: 'c1',
    logDate: today,
    meal: MealType.lunch,
    label: 'Paneer bhurji',
    servingLabel: '150 g',
    grams: 150,
    kcal: 390,
    proteinG: 40,
    carbsG: 6,
    fatG: 16,
    source: 'search',
  );

  @override
  Stream<TodayData> watchDay(DateTime day) {
    watched.add(isoDay(day));
    final date = dateOnly(day);
    return Stream.value(
      TodayData(
        date: date,
        streakDays: 4,
        waterGlasses: 2,
        waterGoal: waterGoal,
        logs: [if (date == today) lunch],
      ),
    );
  }

  @override
  Future<Result<Unit>> addLogs(List<FoodLog> logs) async => const Success(unit);

  @override
  Future<Result<Unit>> updateLog(FoodLog log) async {
    updated.add(log);
    return const Success(unit);
  }

  @override
  Future<Result<Unit>> deleteLog(FoodLog log) async {
    deleted.add(log);
    return const Success(unit);
  }

  @override
  Future<Result<Unit>> setWater(DateTime day, int glasses) async =>
      const Success(unit);
}

Future<void> _pumpToday(WidgetTester tester, TodayRepository repo) async {
  tester.view.physicalSize = const Size(400, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [todayRepositoryProvider.overrideWithValue(repo)],
      child: MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: MaterialApp(
          theme: AppTheme.dark(useNetworkFonts: false),
          home: const Scaffold(body: TodayScreen()),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder _field(String hint) => find.descendant(
  of: find.byWidgetPredicate((w) => w is AppInput && w.hint == hint),
  matching: find.byType(TextField),
);

void main() {
  testWidgets('date switcher visits earlier days and returns to today', (
    tester,
  ) async {
    final repo = _DayRepo();
    await _pumpToday(tester, repo);

    expect(find.textContaining('TODAY · '), findsOneWidget);
    expect(find.text('Back to today'), findsNothing);
    expect(find.textContaining('Paneer bhurji'), findsOneWidget);

    await tester.tap(find.byIcon(LucideIcons.chevronLeft));
    await tester.pumpAndSettle();

    final yesterday = DateTime(
      repo.today.year,
      repo.today.month,
      repo.today.day - 1,
    );
    expect(repo.watched.last, isoDay(yesterday));
    expect(find.textContaining('YESTERDAY · '), findsOneWidget);
    expect(find.text('Back to today'), findsOneWidget);
    expect(find.textContaining('Paneer bhurji'), findsNothing);

    // The right arrow walks forward, and stops at today.
    await tester.tap(find.byIcon(LucideIcons.chevronRight));
    await tester.pumpAndSettle();
    expect(find.textContaining('TODAY · '), findsOneWidget);
    expect(repo.watched.last, isoDay(repo.today));
    final watchedAtToday = repo.watched.length;
    await tester.tap(find.byIcon(LucideIcons.chevronRight));
    await tester.pumpAndSettle();
    expect(repo.watched.length, watchedAtToday);

    await tester.tap(find.byIcon(LucideIcons.chevronLeft));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Back to today'));
    await tester.pumpAndSettle();
    expect(find.textContaining('TODAY · '), findsOneWidget);
    expect(find.text('Back to today'), findsNothing);
    expect(repo.watched.last, isoDay(repo.today));
  });

  testWidgets('tapping a log offers Edit and Delete; Delete asks first', (
    tester,
  ) async {
    final repo = _DayRepo();
    await _pumpToday(tester, repo);

    await tester.tap(find.textContaining('Paneer bhurji'));
    await tester.pumpAndSettle();
    expect(find.text('Edit'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
    expect(find.textContaining('390 kcal'), findsWidgets);

    // First attempt: cancel the confirmation.
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete Paneer bhurji?'), findsOneWidget);
    expect(find.textContaining('from Lunch on'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(repo.deleted, isEmpty);

    // Second attempt: confirm.
    await tester.tap(find.textContaining('Paneer bhurji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(repo.deleted.single.clientId, 'c1');
    expect(find.text('Paneer bhurji removed'), findsOneWidget);
  });

  testWidgets('editing a log saves the changed values', (tester) async {
    final repo = _DayRepo();
    await _pumpToday(tester, repo);

    await tester.tap(find.textContaining('Paneer bhurji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();

    expect(find.text('Edit log'), findsOneWidget);
    await tester.enterText(_field('Name'), 'Paneer bhurji (dinner)');
    await tester.enterText(_field('kcal'), '420');
    await tester.enterText(_field('Protein g'), '38');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final saved = repo.updated.single;
    expect(saved.clientId, 'c1');
    expect(saved.label, 'Paneer bhurji (dinner)');
    expect(saved.kcal, 420);
    expect(saved.proteinG, 38);
    expect(saved.carbsG, 6);
    expect(saved.fatG, 16);
    expect(find.text('Paneer bhurji (dinner) updated'), findsOneWidget);
  });

  testWidgets('editing rejects an empty name or negative numbers', (
    tester,
  ) async {
    final repo = _DayRepo();
    await _pumpToday(tester, repo);

    await tester.tap(find.textContaining('Paneer bhurji'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();

    await tester.enterText(_field('kcal'), '-5');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Numbers must be 0 or more'), findsOneWidget);
    expect(repo.updated, isEmpty);

    await tester.enterText(_field('kcal'), '390');
    await tester.enterText(_field('Name'), '  ');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Add a name and calories'), findsOneWidget);
    expect(repo.updated, isEmpty);
  });
}
