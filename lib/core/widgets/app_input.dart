import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';

class AppInput extends StatelessWidget {
  const AppInput({
    required this.controller,
    required this.hint,
    this.onChanged,
    this.prefix,
    this.keyboardType,
    this.focusNode,
    super.key,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final Widget? prefix;
  final TextInputType? keyboardType;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final radius = BorderRadius.circular(AppRadius.sm);
    return SizedBox(
      height: AppSize.field,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        onChanged: onChanged,
        keyboardType: keyboardType,
        style: context.type.body.copyWith(color: colors.foreground),
        cursorColor: colors.accent,
        decoration: InputDecoration(
          isDense: true,
          hintText: hint,
          hintStyle: context.type.body.copyWith(color: colors.mutedForeground),
          prefixIcon: prefix,
          prefixIconConstraints: const BoxConstraints(
            minWidth: AppSize.field,
            minHeight: AppSize.field,
          ),
          filled: true,
          fillColor: colors.muted,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpace.s16,
            vertical: AppSpace.s12,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(color: colors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: radius,
            borderSide: BorderSide(
              color: colors.accent.withValues(alpha: 0.4),
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}
