import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTheme {
  static ThemeData dark({bool useNetworkFonts = true}) {
    return _build(AppColors.dark, Brightness.dark, useNetworkFonts);
  }

  static ThemeData light({bool useNetworkFonts = true}) {
    return _build(AppColors.light, Brightness.light, useNetworkFonts);
  }

  static ThemeData _build(
    AppColors colors,
    Brightness brightness,
    bool useNetworkFonts,
  ) {
    final type = _typography(colors, useNetworkFonts: useNetworkFonts);
    final scheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.primaryForeground,
      secondary: colors.accent,
      onSecondary: colors.onAccent,
      error: colors.destructive,
      onError: colors.foreground,
      surface: colors.card,
      onSurface: colors.foreground,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: colors.background,
      splashFactory: NoSplash.splashFactory,
      dividerColor: colors.border,
      extensions: [colors, type],
    );
  }

  static AppTypography _typography(
    AppColors colors, {
    required bool useNetworkFonts,
  }) {
    TextStyle style({
      required double size,
      required double line,
      required FontWeight weight,
      Color? color,
      double letterSpacing = 0,
      bool mono = false,
    }) {
      final base = TextStyle(
        fontSize: size,
        height: line / size,
        fontWeight: weight,
        color: color ?? colors.foreground,
        letterSpacing: letterSpacing,
        fontFeatures: mono ? const [FontFeature.tabularFigures()] : null,
      );
      if (!useNetworkFonts) {
        return base;
      }
      return mono
          ? GoogleFonts.geistMono(textStyle: base)
          : GoogleFonts.geist(textStyle: base);
    }

    return AppTypography(
      display: style(size: 40, line: 44, weight: FontWeight.w600, mono: true),
      h1: style(size: 24, line: 32, weight: FontWeight.w600),
      h2: style(size: 18, line: 26, weight: FontWeight.w600),
      body: style(size: 15, line: 22, weight: FontWeight.w400),
      small: style(
        size: 13,
        line: 18,
        weight: FontWeight.w500,
        color: colors.mutedForeground,
      ),
      caption: style(
        size: 11,
        line: 14,
        weight: FontWeight.w500,
        color: colors.mutedForeground,
        letterSpacing: 0.4,
      ),
      mono: style(size: 15, line: 22, weight: FontWeight.w600, mono: true),
      monoLarge: style(size: 22, line: 28, weight: FontWeight.w600, mono: true),
    );
  }
}
