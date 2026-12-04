import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';

class CalorieRing extends StatelessWidget {
  const CalorieRing({required this.eaten, required this.goal, super.key});

  final double eaten;
  final int goal;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final remaining = goal - eaten.round();
    final over = remaining < 0;
    final progress = goal <= 0 ? 0.0 : (eaten / goal).clamp(0.0, 1.0);
    final color = over ? colors.warning : colors.accent;
    final motion = context.motionOff ? Duration.zero : AppMotion.ring;
    return SizedBox(
      width: AppSize.ring,
      height: AppSize.ring,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: context.motionOff ? progress : 0, end: progress),
        duration: motion,
        curve: AppMotion.standard,
        builder: (context, value, _) {
          return Stack(
            alignment: Alignment.center,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      color.withValues(alpha: 0.18),
                      color.withValues(alpha: 0),
                    ],
                  ),
                ),
                child: const SizedBox.expand(),
              ),
              CustomPaint(
                size: const Size.square(AppSize.ring),
                painter: _RingPainter(
                  progress: value,
                  track: colors.muted,
                  valueColor: color,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formatCount(remaining.abs()),
                    style: context.type.display.copyWith(color: color),
                  ),
                  Text(
                    over ? 'kcal over' : 'kcal left',
                    style: context.type.small,
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.track,
    required this.valueColor,
  });

  final double progress;
  final Color track;
  final Color valueColor;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = AppSize.ringStroke;
    final rect = Offset.zero & size;
    final arc = rect.deflate(stroke / 2);
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = track;
    final valuePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = valueColor;
    canvas
      ..drawArc(arc, 0, math.pi * 2, false, trackPaint)
      ..drawArc(arc, -math.pi / 2, math.pi * 2 * progress, false, valuePaint);
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.track != track ||
        oldDelegate.valueColor != valueColor;
  }
}
