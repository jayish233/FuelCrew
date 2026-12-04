import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';

enum AppButtonVariant {
  primary,
  secondary,
  outline,
  ghost,
  accent,
  destructive,
}

class AppButton extends StatefulWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.expand = true,
    this.leading,
    this.trailing,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool expand;
  final Widget? leading;
  final Widget? trailing;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  var _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = widget.onPressed != null;
    final (background, foreground, border) = _colors(colors);
    final scale = _pressed && !context.motionOff ? 0.98 : 1.0;
    final child = AnimatedScale(
      scale: scale,
      duration: AppMotion.press,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(color: border),
        ),
        child: SizedBox(
          height: AppSize.touch,
          width: widget.expand ? double.infinity : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.s16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.leading case final leading?) ...[
                  leading,
                  const SizedBox(width: AppSpace.s8),
                ],
                Text(
                  widget.label,
                  style: context.type.body.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (widget.trailing case final trailing?) ...[
                  const SizedBox(width: AppSpace.s8),
                  trailing,
                ],
              ],
            ),
          ),
        ),
      ),
    );
    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
        onTap: widget.onPressed,
        child: child,
      ),
    );
  }

  (Color, Color, Color) _colors(AppColors colors) {
    return switch (widget.variant) {
      AppButtonVariant.primary => (
        colors.primary,
        colors.primaryForeground,
        colors.primary,
      ),
      AppButtonVariant.secondary => (
        colors.muted,
        colors.foreground,
        colors.muted,
      ),
      AppButtonVariant.outline => (
        colors.card,
        colors.foreground,
        colors.border,
      ),
      AppButtonVariant.ghost => (
        Colors.transparent,
        colors.foreground,
        Colors.transparent,
      ),
      AppButtonVariant.accent => (
        colors.accent,
        colors.onAccent,
        colors.accent,
      ),
      AppButtonVariant.destructive => (
        colors.destructive,
        colors.foreground,
        colors.destructive,
      ),
    };
  }
}
