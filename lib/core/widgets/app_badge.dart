import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';

class AppBadge extends StatelessWidget {
  const AppBadge({required this.label, this.color, super.key});

  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tint = color ?? colors.mutedForeground;
    final background = color == null
        ? colors.muted
        : tint.withValues(alpha: 0.15);
    return Container(
      height: AppSize.badge,
      padding: const EdgeInsets.symmetric(horizontal: AppSpace.s8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(
        label,
        style: context.type.caption.copyWith(
          color: color ?? colors.foreground,
          letterSpacing: 0,
        ),
      ),
    );
  }
}
