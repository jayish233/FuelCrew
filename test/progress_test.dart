import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/app/theme/app_theme.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/progress/data/progress_repository.dart';
import 'package:fuelcrew/features/progress/domain/progress_builder.dart';
import 'package:fuelcrew/features/progress/domain/progress_snapshot.dart';
import 'package:fuelcrew/features/progress/presentation/progress_screen.dart';

// Saturday 5 Dec 2026, evening.
final _now = DateTime(2026, 12, 5, 18);
DateTime _ago(int days) => DateTime(2026, 12, 5 - days);

SummaryDay _day(
  int ago,
  double kcal, {
  double protein = 100,
  bool hit = false,
}) => (day: _ago(ago), kcal: kcal, protein: protein, hitKcal: hit);

ProgressSnapshot _build(
  ProgressRange range, {
  List<SummaryDay> days = const [],
  List<WeighIn> weights = const [],
}) => buildProgress(
  range: range,
  now: _now,
  days: days,
  weights: weights,
  kcalGoal: 2000,
);

void main() {
  group('buildProgress', () {
    test('week: today is the grey bar and stays out of the stats', () {
      final p = _build(
        ProgressRange.week,
        days: [
          _day(0, 500, protein: 20), // today, still eating
          _day(1, 2000, protein: 120, hit: true),
          _day(2, 2300, protein: 80), // > 2200: over
          _day(3, 1800, hit: true),
          _day(7, 9999), // outside the week
        ],
      );
      expect(p.avgKcal, 2033); // (2000 + 2300 + 1800) / 3
      expect(p.avgProtein, 100);
      expect(p.adherencePercent, 67); // 2 of 3 logged days
      expect([for (final d in p.days) d.label].join(), 'SMTWTFS');
      expect(
        [for (final d in p.days) d.kcal],
        [0, 0, 0, 1800, 2300, 2000, 500],
      );
      expect(
        [for (final d in p.days) d.overGoal],
        [
          false, false, false, false, true, false, false, //
        ],
      );
      expect(p.days.last.isToday, isTrue);
      expect(p.days.where((d) => d.isToday), hasLength(1));
    });

    test('nothing logged: zeros, no weight, no crash', () {
      final p = _build(ProgressRange.week);
      expect(p.adherencePercent, 0);
      expect(p.avgKcal, 0);
      expect(p.weightSeries, isEmpty);
      expect(p.weightKg, 0);
      expect(p.weightDeltaLabel, '');
      expect(p.days, hasLength(7));
    });

    test('month: 5 weekly averages of finished days', () {
      final p = _build(
        ProgressRange.month,
        days: [
          _day(0, 100), // today: left out
          _day(1, 2000),
          _day(2, 2400),
          _day(30, 1500),
          _day(40, 9999), // before the 5 weeks
        ],
      );
      expect(
        [for (final d in p.days) d.label],
        ['1 Nov', '8 Nov', '15 Nov', '22 Nov', '29 Nov'],
      );
      expect([for (final d in p.days) d.kcal], [1500, 0, 0, 0, 2200]);
      expect(p.days.any((d) => d.isToday), isFalse);
      expect(p.avgKcal, 1967);
    });

    test('all: one bar per month since the first log, at most 12', () {
      final short = _build(ProgressRange.all, days: [_day(40, 2000)]);
      expect([for (final d in short.days) d.label], ['Oct', 'Nov', 'Dec']);
      expect(short.days.first.kcal, 2000);

      final long = _build(ProgressRange.all, days: [_day(364, 2000)]);
      expect(long.days, hasLength(12));
      expect(long.days.first.label, 'Jan');
      expect(long.days.last.label, 'Dec');
    });

    test('weight: 7-day average uses weigh-ins from before the range', () {
      final p = _build(
        ProgressRange.week,
        weights: [
          (day: _ago(13), kg: 80), // 7+ days before the first weigh-in shown
          (day: _ago(7), kg: 78), // only feeds the average
          (day: _ago(6), kg: 76),
          (day: _ago(0), kg: 74),
        ],
      );
      expect(p.weightSeries, [76, 74]);
      expect(p.weightAverage, [77, 75]); // (78 + 76) / 2, then (76 + 74) / 2
      expect(p.weightKg, 75);
      expect(p.weightDeltaLabel, '−2.0 kg · 6 days');
    });
  });

  test('weightDelta', () {
    expect(weightDelta(-1.44, 28), '−1.4 kg · 4 wks');
    expect(weightDelta(0.3, 5), '+0.3 kg · 5 days');
    expect(weightDelta(0.01, 1), '0.0 kg · 1 day');
  });

  group('ProgressScreen', () {
    late _FakeProgress repo;

    Future<void> pump(WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [progressRepositoryProvider.overrideWithValue(repo)],
          child: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: MaterialApp(
              theme: AppTheme.dark(useNetworkFonts: false),
              home: const Scaffold(body: ProgressScreen()),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    setUp(() => repo = _FakeProgress());

    testWidgets('a weigh-in reloads the chart', (tester) async {
      await pump(tester);
      expect(find.text('No weigh-ins in this range yet'), findsOneWidget);
      expect(find.text('67%'), findsOneWidget);

      await tester.tap(find.text('Log weight'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'abc');
      await tester.tap(find.text('Save'));
      await tester.pump();
      expect(find.text('Enter your weight in kg'), findsOneWidget);

      await tester.enterText(find.byType(TextField), '74,6');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(repo.logged, [74.6]);
      expect(find.text('Weight saved'), findsOneWidget);
      expect(find.text('No weigh-ins in this range yet'), findsNothing);
      expect(find.textContaining('74.6 ', findRichText: true), findsOneWidget);
    });

    testWidgets('a failed load offers Retry', (tester) async {
      repo.fail = true;
      await pump(tester);
      expect(find.text('Could not load your progress'), findsOneWidget);

      repo.fail = false;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.text('67%'), findsOneWidget);
    });
  });
}

final class _FakeProgress implements ProgressRepository {
  final logged = <double>[];
  bool fail = false;

  @override
  Future<Result<ProgressSnapshot>> load(ProgressRange range) async {
    if (fail) {
      return const Failure('Network error. Try again.');
    }
    return Success(
      _build(
        range,
        days: [
          _day(1, 2000, hit: true),
          _day(2, 2300),
          _day(3, 1900, hit: true),
        ],
        weights: [for (final kg in logged) (day: _ago(0), kg: kg)],
      ),
    );
  }

  @override
  Future<Result<Unit>> logWeight(double kg) async {
    logged.add(kg);
    return const Success(unit);
  }
}
