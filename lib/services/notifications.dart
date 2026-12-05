import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

part 'notifications.g.dart';

/// One daily meal reminder on this device.
typedef MealReminder = ({MealType meal, TimeOfDay time, bool on});

/// Breakfast / lunch / dinner, all off until the user turns them on.
const defaultReminders = <MealReminder>[
  (meal: MealType.breakfast, time: TimeOfDay(hour: 9, minute: 0), on: false),
  (meal: MealType.lunch, time: TimeOfDay(hour: 13, minute: 30), on: false),
  (meal: MealType.dinner, time: TimeOfDay(hour: 20, minute: 30), on: false),
];

/// Local meal reminders. Scheduled on the device, so they work offline and
/// need no Firebase project.
abstract interface class ReminderScheduler {
  /// The reminders as currently scheduled, on top of [defaultReminders].
  Future<List<MealReminder>> load();

  /// Replaces every meal reminder with the ones that are on.
  Future<Result<Unit>> save(List<MealReminder> reminders);
}

/// Reminder ids, clear of anything else the app may schedule later.
int reminderId(MealType meal) => 100 + meal.index;

/// "13:30" in the notification payload, so `load` can read the time back.
String timePayload(TimeOfDay t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

TimeOfDay? parseTimePayload(String? payload) {
  final parts = payload?.split(':');
  if (parts == null || parts.length != 2) {
    return null;
  }
  final h = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) {
    return null;
  }
  return TimeOfDay(hour: h, minute: m);
}

/// Merges what the OS has pending into the defaults.
// shortcut: the OS's pending list is the only store, so a reminder that is
// switched off forgets its custom time; add a prefs store if users mind.
List<MealReminder> remindersFrom(Iterable<({int id, String? payload})> pending) {
  return [
    for (final r in defaultReminders)
      switch (pending
          .where((p) => p.id == reminderId(r.meal))
          .map((p) => parseTimePayload(p.payload))
          .firstOrNull) {
        final TimeOfDay time => (meal: r.meal, time: time, on: true),
        null => r,
      },
  ];
}

/// The next [time] at or after [now], in [now]'s zone.
tz.TZDateTime nextAt(TimeOfDay time, tz.TZDateTime now) {
  final today = tz.TZDateTime(
    now.location,
    now.year,
    now.month,
    now.day,
    time.hour,
    time.minute,
  );
  return today.isAfter(now) ? today : today.add(const Duration(days: 1));
}

final class LocalReminderScheduler implements ReminderScheduler {
  final _plugin = FlutterLocalNotificationsPlugin();
  Future<void>? _ready;

  Future<void> _init() async {
    tz_data.initializeTimeZones();
    final zone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(zone.identifier));
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        // Ask only when the user turns a reminder on.
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
  }

  Future<void> get _ensureReady => _ready ??= _init();

  @override
  Future<List<MealReminder>> load() async {
    try {
      await _ensureReady;
      final pending = await _plugin.pendingNotificationRequests();
      return remindersFrom([
        for (final p in pending) (id: p.id, payload: p.payload),
      ]);
    } on Object {
      return defaultReminders;
    }
  }

  @override
  Future<Result<Unit>> save(List<MealReminder> reminders) async {
    try {
      await _ensureReady;
      final on = reminders.where((r) => r.on).toList();
      if (on.isNotEmpty && !await _askPermission()) {
        return const Failure(
          'Notifications are off for FuelCrew. Turn them on in Settings.',
        );
      }
      for (final r in reminders) {
        await _plugin.cancel(id: reminderId(r.meal));
      }
      for (final r in on) {
        await _plugin.zonedSchedule(
          id: reminderId(r.meal),
          title: 'Log your ${r.meal.label.toLowerCase()}',
          body: 'A quick log keeps your crew streak going.',
          payload: timePayload(r.time),
          scheduledDate: nextAt(r.time, tz.TZDateTime.now(tz.local)),
          matchDateTimeComponents: DateTimeComponents.time,
          // Inexact: a few minutes late is fine and needs no alarm permission.
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          notificationDetails: const NotificationDetails(
            android: AndroidNotificationDetails(
              'meal_reminders',
              'Meal reminders',
              channelDescription: 'Daily reminders to log your meals',
            ),
            iOS: DarwinNotificationDetails(),
          ),
        );
      }
      return const Success(unit);
    } on Object {
      return const Failure('Could not schedule reminders. Try again.');
    }
  }

  Future<bool> _askPermission() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      return await android.requestNotificationsPermission() ?? false;
    }
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    return await ios?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        ) ??
        false;
  }
}

@Riverpod(keepAlive: true)
ReminderScheduler reminderScheduler(Ref ref) => LocalReminderScheduler();
