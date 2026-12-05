import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/app/theme/app_theme.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/profile/presentation/meal_reminders_sheet.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/services/notifications.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

void main() {
  group('reminder logic', () {
    setUpAll(tz_data.initializeTimeZones);

    test('nextAt: later today, else tomorrow', () {
      final ist = tz.getLocation('Asia/Kolkata');
      final now = tz.TZDateTime(ist, 2026, 12, 5, 13, 30);
      const lunch = TimeOfDay(hour: 13, minute: 30);
      const dinner = TimeOfDay(hour: 20, minute: 30);
      expect(nextAt(dinner, now), tz.TZDateTime(ist, 2026, 12, 5, 20, 30));
      // Exactly now has passed: tomorrow, across the month end too.
      expect(nextAt(lunch, now), tz.TZDateTime(ist, 2026, 12, 6, 13, 30));
      expect(
        nextAt(lunch, tz.TZDateTime(ist, 2026, 12, 31, 14)),
        tz.TZDateTime(ist, 2027, 1, 1, 13, 30),
      );
    });

    test('payload round-trip and bad payloads', () {
      const t = TimeOfDay(hour: 7, minute: 5);
      expect(timePayload(t), '07:05');
      expect(parseTimePayload('07:05'), t);
      for (final bad in [null, '', '7', '24:00', '12:60', 'a:b']) {
        expect(parseTimePayload(bad), isNull, reason: '$bad');
      }
    });

    test('remindersFrom reads pending reminders over the defaults', () {
      final rs = remindersFrom([
        (id: reminderId(MealType.lunch), payload: '12:15'),
        (id: 7, payload: '08:00'), // not ours
        (id: reminderId(MealType.dinner), payload: 'junk'),
      ]);
      expect(rs.map((r) => r.meal), [
        MealType.breakfast,
        MealType.lunch,
        MealType.dinner,
      ]);
      expect(rs[0].on, isFalse);
      expect(rs[1], (
        meal: MealType.lunch,
        time: const TimeOfDay(hour: 12, minute: 15),
        on: true,
      ));
      expect(rs[2], defaultReminders[2]);
    });
  });

  group('MealRemindersSheet', () {
    late _FakeScheduler scheduler;

    Future<void> pump(WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [reminderSchedulerProvider.overrideWithValue(scheduler)],
          child: MaterialApp(
            theme: AppTheme.dark(useNetworkFonts: false),
            home: const Scaffold(body: MealRemindersSheet()),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    setUp(() => scheduler = _FakeScheduler());

    testWidgets('turning lunch on schedules it', (tester) async {
      await pump(tester);
      expect(find.text('Lunch'), findsOneWidget);
      await tester.tap(find.byType(Switch).at(1));
      await tester.pumpAndSettle();

      expect(scheduler.saved.single.where((r) => r.on).map((r) => r.meal), [
        MealType.lunch,
      ]);
      final switches = tester.widgetList<Switch>(find.byType(Switch));
      expect(switches.map((s) => s.value), [false, true, false]);
    });

    testWidgets('a refused permission toasts and stays off', (tester) async {
      scheduler.fail = true;
      await pump(tester);
      await tester.tap(find.byType(Switch).first);
      await tester.pumpAndSettle();

      expect(find.textContaining('Notifications are off'), findsOneWidget);
      final switches = tester.widgetList<Switch>(find.byType(Switch));
      expect(switches.first.value, isFalse);
    });
  });
}

final class _FakeScheduler implements ReminderScheduler {
  final saved = <List<MealReminder>>[];
  bool fail = false;

  @override
  Future<List<MealReminder>> load() async => defaultReminders;

  @override
  Future<Result<Unit>> save(List<MealReminder> reminders) async {
    if (fail) {
      return const Failure(
        'Notifications are off for FuelCrew. Turn them on in Settings.',
      );
    }
    saved.add(reminders);
    return const Success(unit);
  }
}
