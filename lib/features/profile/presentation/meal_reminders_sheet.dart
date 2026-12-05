import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/services/notifications.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'meal_reminders_sheet.g.dart';

/// This device's meal reminders.
@riverpod
class MealReminders extends _$MealReminders {
  @override
  Future<List<MealReminder>> build() =>
      ref.read(reminderSchedulerProvider).load();

  /// Returns a message to toast, or null on success.
  Future<String?> set(MealReminder changed) async {
    final next = [
      for (final r in state.value ?? defaultReminders)
        if (r.meal == changed.meal) changed else r,
    ];
    final result = await ref.read(reminderSchedulerProvider).save(next);
    if (result case Failure(:final message)) {
      return message;
    }
    state = AsyncData(next);
    return null;
  }
}

Future<void> showMealRemindersSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: context.colors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
    ),
    builder: (_) => const MealRemindersSheet(),
  );
}

class MealRemindersSheet extends ConsumerWidget {
  const MealRemindersSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminders = ref.watch(mealRemindersProvider).value;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpace.screen),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Meal reminders', style: context.type.h2),
            const SizedBox(height: AppSpace.s4),
            Text('A daily nudge on this phone.', style: context.type.small),
            const SizedBox(height: AppSpace.s12),
            if (reminders == null)
              const Center(child: CircularProgressIndicator())
            else
              for (final r in reminders) _Row(reminder: r),
          ],
        ),
      ),
    );
  }
}

class _Row extends ConsumerWidget {
  const _Row({required this.reminder});

  final MealReminder reminder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = reminder;
    Future<void> set(MealReminder next) async {
      final error = await ref.read(mealRemindersProvider.notifier).set(next);
      if (error != null && context.mounted) {
        showAppToast(context, error);
      }
    }

    return Row(
      children: [
        Expanded(child: Text(r.meal.label, style: context.type.body)),
        AppButton(
          label: r.time.format(context),
          variant: AppButtonVariant.ghost,
          expand: false,
          onPressed: () async {
            final time = await showTimePicker(
              context: context,
              initialTime: r.time,
            );
            if (time != null) {
              // Picking a time turns the reminder on.
              await set((meal: r.meal, time: time, on: true));
            }
          },
        ),
        Switch(
          value: r.on,
          activeThumbColor: context.colors.accent,
          onChanged: (on) => set((meal: r.meal, time: r.time, on: on)),
        ),
      ],
    );
  }
}
