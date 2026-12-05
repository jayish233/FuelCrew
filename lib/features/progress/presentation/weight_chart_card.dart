import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/features/progress/domain/progress_snapshot.dart';
import 'package:fuelcrew/features/progress/presentation/log_weight_button.dart';

class WeightChartCard extends StatelessWidget {
  const WeightChartCard({required this.snapshot, super.key});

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
              Expanded(child: Text('Weight', style: context.type.h2)),
              Text(
                snapshot.weightDeltaLabel,
                style: context.type.small.copyWith(color: colors.accent),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.s8),
          if (snapshot.weightSeries.isEmpty)
            Text('No weigh-ins in this range yet', style: context.type.body)
          else ...[
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: snapshot.weightKg.toStringAsFixed(1),
                    style: context.type.display,
                  ),
                  TextSpan(text: '  kg · 7-day avg', style: context.type.small),
                ],
              ),
            ),
            const SizedBox(height: AppSpace.s12),
            SizedBox(
              height: 140,
              child: LineChart(
                LineChartData(
                  minY: _min(snapshot) - 0.4,
                  maxY: _max(snapshot) + 0.4,
                  gridData: FlGridData(
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) =>
                        FlLine(color: colors.border, strokeWidth: 1),
                  ),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineTouchData: const LineTouchData(enabled: false),
                  lineBarsData: [
                    _line(
                      snapshot.weightSeries,
                      colors.mutedForeground,
                      showLastDot: false,
                    ),
                    _line(
                      snapshot.weightAverage,
                      colors.accent,
                      showLastDot: true,
                    ),
                  ],
                ),
                duration: motion ? AppMotion.ring : Duration.zero,
              ),
            ),
          ],
          const SizedBox(height: AppSpace.s12),
          const LogWeightButton(),
        ],
      ),
    );
  }

  LineChartBarData _line(
    List<double> series,
    Color color, {
    required bool showLastDot,
  }) {
    return LineChartBarData(
      spots: [
        for (var index = 0; index < series.length; index++)
          FlSpot(index.toDouble(), series[index]),
      ],
      isCurved: true,
      color: color,
      barWidth: 3,
      dotData: FlDotData(
        getDotPainter: (spot, percent, bar, index) {
          final last = showLastDot && index == series.length - 1;
          return FlDotCirclePainter(radius: last ? 4 : 0, color: color);
        },
      ),
    );
  }

  double _min(ProgressSnapshot snapshot) {
    final values = [...snapshot.weightSeries, ...snapshot.weightAverage];
    return values.reduce((a, b) => a < b ? a : b);
  }

  double _max(ProgressSnapshot snapshot) {
    final values = [...snapshot.weightSeries, ...snapshot.weightAverage];
    return values.reduce((a, b) => a > b ? a : b);
  }
}
