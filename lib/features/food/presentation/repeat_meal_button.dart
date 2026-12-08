import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One tap logs [logs] (an earlier day's meal) again.
class RepeatMealButton extends StatelessWidget {
  const RepeatMealButton({
    required this.logs,
    required this.today,
    required this.onPressed,
    super.key,
  });

  final List<FoodLog> logs;
  final DateTime today;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final kcal = logs.fold<double>(0, (sum, log) => sum + log.kcal);
    final items = logs.length == 1 ? logs.first.label : '${logs.length} items';
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: colors.border),
        ),
        child: SizedBox(
          height: AppSize.touch,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.s12),
            child: Row(
              children: [
                Icon(
                  LucideIcons.repeat,
                  size: AppSize.icon,
                  color: colors.accent,
                ),
                const SizedBox(width: AppSpace.s8),
                Expanded(
                  child: Text(
                    'Repeat ${_dayName(logs.first.logDate)} · $items',
                    style: context.type.body,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text('${formatCount(kcal)} kcal', style: context.type.mono),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _dayName(DateTime day) {
    const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final yesterday = DateTime(today.year, today.month, today.day - 1);
    return day == yesterday ? 'yesterday' : names[day.weekday - 1];
  }
}
