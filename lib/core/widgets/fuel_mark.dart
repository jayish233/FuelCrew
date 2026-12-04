import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class FuelMark extends StatelessWidget {
  const FuelMark({this.size = 72, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  colors.accent.withValues(alpha: 0.2),
                  colors.accent.withValues(alpha: 0),
                ],
              ),
            ),
            child: const SizedBox.expand(),
          ),
          CustomPaint(
            size: Size.square(size),
            painter: _MarkPainter(color: colors.accent),
          ),
          Icon(LucideIcons.flame, color: colors.accent, size: size * 0.34),
        ],
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.08;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = color;
    final rect = (Offset.zero & size).deflate(stroke);
    canvas.drawArc(rect, math.pi * 0.15, math.pi * 1.45, false, paint);
  }

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) => oldDelegate.color != color;
}
