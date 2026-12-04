import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/features/progress/domain/progress_snapshot.dart';

class CalorieBarCard extends StatelessWidget {
  const CalorieBarCard({required this.snapshot, super.key});

  final ProgressSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final motion = !context.motionOff;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text('Calories vs goal', style: context.type.h2)),
              Text(
                'Goal ${formatCount(snapshot.kcalGoal)}',
                style: context.type.small,
              ),
            ],
          ),
          const SizedBox(height: AppSpace.s16),
          SizedBox(
            height: 160,
            child: BarChart(
              BarChartData(
                maxY: snapshot.kcalGoal * 1.3,
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                barTouchData: const BarTouchData(enabled: false),
                extraLinesData: ExtraLinesData(
                  horizontalLines: [
                    HorizontalLine(
                      y: snapshot.kcalGoal.toDouble(),
                      color: colors.mutedForeground,
                      strokeWidth: 1,
                      dashArray: [4, 4],
                    ),
                  ],
                ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(),
                  rightTitles: const AxisTitles(),
                  leftTitles: const AxisTitles(),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index < 0 || index >= snapshot.days.length) {
                          return const SizedBox.shrink();
                        }
                        return Padding(
                          padding: const EdgeInsets.only(top: AppSpace.s8),
                          child: Text(
                            snapshot.days[index].label,
                            style: context.type.caption,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: [
                  for (var index = 0; index < snapshot.days.length; index++)
                    BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: snapshot.days[index].kcal,
                          width: 16,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(AppRadius.sm),
                          ),
                          color: _color(snapshot.days[index], colors),
                        ),
                      ],
                    ),
                ],
              ),
              duration: motion ? AppMotion.ring : Duration.zero,
            ),
          ),
          const SizedBox(height: AppSpace.s12),
          Row(
            children: [
              _Legend(color: colors.accent, label: 'Within goal'),
              const SizedBox(width: AppSpace.s12),
              _Legend(color: colors.warning, label: 'Over'),
              const SizedBox(width: AppSpace.s12),
              _Legend(color: colors.mutedForeground, label: 'Today'),
            ],
          ),
        ],
      ),
    );
  }

  Color _color(DayBar day, AppColors colors) {
    if (day.isToday) {
      return colors.mutedForeground;
    }
    if (day.overGoal) {
      return colors.warning;
    }
    return colors.accent;
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: const SizedBox.square(dimension: 8),
        ),
        const SizedBox(width: AppSpace.s4),
        Text(label, style: context.type.small),
      ],
    );
  }
}
