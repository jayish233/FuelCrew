import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/food/presentation/show_add_food_sheet.dart';
import 'package:fuelcrew/features/profile/domain/user_profile.dart';
import 'package:fuelcrew/features/profile/presentation/profile_builder.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:fuelcrew/features/today/presentation/date_switcher.dart';
import 'package:fuelcrew/features/today/presentation/log_actions.dart';
import 'package:fuelcrew/features/today/presentation/low_intake_note.dart';
import 'package:fuelcrew/features/today/presentation/meal_section.dart';
import 'package:fuelcrew/features/today/presentation/today_controller.dart';
import 'package:fuelcrew/features/today/presentation/today_summary.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class TodayScreen extends ConsumerStatefulWidget {
  const TodayScreen({super.key});

  @override
  ConsumerState<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends ConsumerState<TodayScreen> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // Coming back after midnight should land on the new day, not yesterday.
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.read(todayControllerProvider.notifier).refreshDay(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProfileBuilder(builder: _body);
  }

  Widget _body(UserProfile profile) {
    final today = ref.watch(todayControllerProvider);
    final snacks = today.logsFor(MealType.snacks);
    final dinner = today.logsFor(MealType.dinner);
    void tapLog(FoodLog log) => showLogActions(context, ref, log);
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        AppSpace.s16,
        AppSpace.screen,
        120,
      ),
      children: [
        DateSwitcher(today: today),
        const SizedBox(height: AppSpace.s12),
        Row(
          children: [
            Expanded(
              child: Text(
                'Hey, ${profile.displayName}',
                style: context.type.h1,
              ),
            ),
            _StreakChip(days: today.streakDays),
          ],
        ),
        const SizedBox(height: AppSpace.s16),
        TodaySummary(today: today, profile: profile),
        const SizedBox(height: AppSpace.s12),
        if (profile.bmr case final bmr?
            when underBmrStreak(today.recentDaysKcal, bmr)) ...[
          LowIntakeNote(bmr: bmr),
          const SizedBox(height: AppSpace.s12),
        ],
        _WaterRow(today: today),
        const SizedBox(height: AppSpace.s12),
        MealSection(
          meal: MealType.breakfast,
          logs: today.logsFor(MealType.breakfast),
          onAdd: () => showAddFoodSheet(context, MealType.breakfast),
          onTapLog: tapLog,
        ),
        const SizedBox(height: AppSpace.s12),
        MealSection(
          meal: MealType.lunch,
          logs: today.logsFor(MealType.lunch),
          onAdd: () => showAddFoodSheet(context, MealType.lunch),
          onTapLog: tapLog,
        ),
        const SizedBox(height: AppSpace.s12),
        if (snacks.isEmpty && dinner.isEmpty)
          EmptyMealsRow(onAdd: () => showAddFoodSheet(context, MealType.snacks))
        else ...[
          MealSection(
            meal: MealType.snacks,
            logs: snacks,
            onAdd: () => showAddFoodSheet(context, MealType.snacks),
            onTapLog: tapLog,
          ),
          const SizedBox(height: AppSpace.s12),
          MealSection(
            meal: MealType.dinner,
            logs: dinner,
            onAdd: () => showAddFoodSheet(context, MealType.dinner),
            onTapLog: tapLog,
          ),
        ],
      ],
    );
  }
}

class _StreakChip extends StatelessWidget {
  const _StreakChip({required this.days});

  final int days;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.muted,
        borderRadius: BorderRadius.circular(AppRadius.full),
        border: Border.all(color: colors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpace.s12,
          vertical: AppSpace.s8,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(LucideIcons.flame, size: AppSize.icon, color: colors.accent),
            const SizedBox(width: AppSpace.s8),
            Text(
              '$days day streak',
              style: context.type.small.copyWith(color: colors.foreground),
            ),
          ],
        ),
      ),
    );
  }
}

class _WaterRow extends ConsumerWidget {
  const _WaterRow({required this.today});

  final TodayData today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    return AppCard(
      child: Row(
        children: [
          Icon(LucideIcons.droplet, color: colors.protein, size: AppSize.icon),
          const SizedBox(width: AppSpace.s12),
          Expanded(
            child: Text(
              'Water  ${today.waterGlasses} / ${today.waterGoal} glasses',
              style: context.type.body,
            ),
          ),
          _PlusButton(
            onPressed: () async {
              if (today.waterGlasses >= today.waterGoal) {
                showAppToast(context, 'Water goal hit');
                return;
              }
              final error = await ref
                  .read(todayControllerProvider.notifier)
                  .addGlass();
              if (error != null && context.mounted) {
                showAppToast(context, error);
              }
            },
          ),
        ],
      ),
    );
  }
}

class _PlusButton extends StatelessWidget {
  const _PlusButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Ink(
        width: AppSize.touch,
        height: AppSize.touch,
        decoration: BoxDecoration(
          color: colors.muted,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: colors.border),
        ),
        child: Icon(
          LucideIcons.plus,
          size: AppSize.icon,
          color: colors.foreground,
        ),
      ),
    );
  }
}
