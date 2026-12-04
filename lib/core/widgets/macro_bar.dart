import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';

class MacroBar extends StatelessWidget {
  const MacroBar({
    required this.label,
    required this.eaten,
    required this.target,
    required this.color,
    super.key,
  });

  final String label;
  final double eaten;
  final int target;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final over = target > 0 && eaten > target;
    final fill = target <= 0 ? 0.0 : (eaten / target).clamp(0.0, 1.0);
    final barColor = over ? colors.warning : color;
    final motion = context.motionOff ? Duration.zero : AppMotion.ring;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.type.small),
        const SizedBox(height: AppSpace.s8),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.full),
          child: SizedBox(
            height: AppSize.bar,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: context.motionOff ? fill : 0, end: fill),
              duration: motion,
              curve: AppMotion.standard,
              builder: (context, value, _) {
                return LinearProgressIndicator(
                  value: value,
                  backgroundColor: colors.muted,
                  color: barColor,
                  minHeight: AppSize.bar,
                );
              },
            ),
          ),
        ),
        const SizedBox(height: AppSpace.s8),
        Text(
          '${formatMacro(eaten)} / ${target}g',
          style: context.type.mono.copyWith(
            fontSize: context.type.small.fontSize,
          ),
        ),
      ],
    );
  }
}
