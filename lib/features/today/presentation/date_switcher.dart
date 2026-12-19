import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:fuelcrew/features/today/presentation/today_controller.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Arrows either side of the day label. Switches the day Today is showing;
/// "Back to today" appears whenever an earlier day is on screen.
class DateSwitcher extends ConsumerWidget {
  const DateSwitcher({required this.today, super.key});

  final TodayData today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(todayControllerProvider.notifier);
    final realToday = dateOnly(DateTime.now());
    final isToday = today.date == realToday;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _DayArrow(
              icon: LucideIcons.chevronLeft,
              label: 'Previous day',
              onPressed: controller.previousDay,
            ),
            Expanded(
              child: Center(
                child: Text(
                  formatDayHeading(today.date, realToday),
                  style: context.type.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            _DayArrow(
              icon: LucideIcons.chevronRight,
              label: 'Next day',
              onPressed: isToday ? null : controller.nextDay,
            ),
          ],
        ),
        if (!isToday)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: controller.goToToday,
              style: TextButton.styleFrom(
                minimumSize: const Size(AppSize.touch, AppSize.touch),
                padding: EdgeInsets.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'Back to today',
                style: context.type.small.copyWith(
                  color: context.colors.accent,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _DayArrow extends StatelessWidget {
  const _DayArrow({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = onPressed != null;
    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      child: InkWell(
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
            icon,
            size: AppSize.icon,
            color: enabled
                ? colors.foreground
                : colors.mutedForeground.withValues(alpha: 0.4),
          ),
        ),
      ),
    );
  }
}
