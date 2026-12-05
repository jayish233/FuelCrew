import 'package:flutter/material.dart';

abstract final class AppSpace {
  static const double s4 = 4;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s40 = 40;
  static const double screen = 20;
}

abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double full = 999;
}

abstract final class AppSize {
  static const double touch = 44;
  static const double field = 52;
  static const double fab = 56;
  static const double ring = 200;
  static const double ringStroke = 14;
  static const double icon = 20;
  static const double avatar = 36;
  static const double bar = 8;
  static const double badge = 22;
}

abstract final class AppMotion {
  static const Duration ring = Duration(milliseconds: 600);
  static const Duration sheet = Duration(milliseconds: 280);
  static const Duration press = Duration(milliseconds: 80);
  static const Curve standard = Curves.easeOutCubic;
}

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.card,
    required this.muted,
    required this.border,
    required this.foreground,
    required this.mutedForeground,
    required this.primary,
    required this.primaryForeground,
    required this.accent,
    required this.onAccent,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.warning,
    required this.destructive,
  });

  final Color background;
  final Color card;
  final Color muted;
  final Color border;
  final Color foreground;
  final Color mutedForeground;
  final Color primary;
  final Color primaryForeground;
  final Color accent;
  final Color onAccent;
  final Color protein;
  final Color carbs;
  final Color fat;
  final Color warning;
  final Color destructive;

  static const dark = AppColors(
    background: Color(0xFF09090B),
    card: Color(0xFF111113),
    muted: Color(0xFF18181B),
    border: Color(0xFF27272A),
    foreground: Color(0xFFFAFAFA),
    mutedForeground: Color(0xFFA1A1AA),
    primary: Color(0xFFFAFAFA),
    primaryForeground: Color(0xFF09090B),
    accent: Color(0xFFA3E635),
    onAccent: Color(0xFF09090B),
    protein: Color(0xFF60A5FA),
    carbs: Color(0xFFFBBF24),
    fat: Color(0xFFF472B6),
    warning: Color(0xFFF59E0B),
    destructive: Color(0xFFEF4444),
  );

  static const light = AppColors(
    background: Color(0xFFFFFFFF),
    card: Color(0xFFFFFFFF),
    muted: Color(0xFFF4F4F5),
    border: Color(0xFFE4E4E7),
    foreground: Color(0xFF09090B),
    mutedForeground: Color(0xFF71717A),
    primary: Color(0xFF18181B),
    primaryForeground: Color(0xFFFAFAFA),
    accent: Color(0xFF65A30D),
    onAccent: Color(0xFF09090B),
    protein: Color(0xFF2563EB),
    carbs: Color(0xFFD97706),
    fat: Color(0xFFDB2777),
    warning: Color(0xFFD97706),
    destructive: Color(0xFFDC2626),
  );

  @override
  AppColors copyWith({
    Color? background,
    Color? card,
    Color? muted,
    Color? border,
    Color? foreground,
    Color? mutedForeground,
    Color? primary,
    Color? primaryForeground,
    Color? accent,
    Color? onAccent,
    Color? protein,
    Color? carbs,
    Color? fat,
    Color? warning,
    Color? destructive,
  }) {
    return AppColors(
      background: background ?? this.background,
      card: card ?? this.card,
      muted: muted ?? this.muted,
      border: border ?? this.border,
      foreground: foreground ?? this.foreground,
      mutedForeground: mutedForeground ?? this.mutedForeground,
      primary: primary ?? this.primary,
      primaryForeground: primaryForeground ?? this.primaryForeground,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fat: fat ?? this.fat,
      warning: warning ?? this.warning,
      destructive: destructive ?? this.destructive,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }
    return AppColors(
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      border: Color.lerp(border, other.border, t)!,
      foreground: Color.lerp(foreground, other.foreground, t)!,
      mutedForeground: Color.lerp(mutedForeground, other.mutedForeground, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryForeground: Color.lerp(
        primaryForeground,
        other.primaryForeground,
        t,
      )!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      protein: Color.lerp(protein, other.protein, t)!,
      carbs: Color.lerp(carbs, other.carbs, t)!,
      fat: Color.lerp(fat, other.fat, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      destructive: Color.lerp(destructive, other.destructive, t)!,
    );
  }
}

@immutable
class AppTypography extends ThemeExtension<AppTypography> {
  const AppTypography({
    required this.display,
    required this.h1,
    required this.h2,
    required this.body,
    required this.small,
    required this.caption,
    required this.mono,
    required this.monoLarge,
  });

  final TextStyle display;
  final TextStyle h1;
  final TextStyle h2;
  final TextStyle body;
  final TextStyle small;
  final TextStyle caption;
  final TextStyle mono;
  final TextStyle monoLarge;

  @override
  AppTypography copyWith({
    TextStyle? display,
    TextStyle? h1,
    TextStyle? h2,
    TextStyle? body,
    TextStyle? small,
    TextStyle? caption,
    TextStyle? mono,
    TextStyle? monoLarge,
  }) {
    return AppTypography(
      display: display ?? this.display,
      h1: h1 ?? this.h1,
      h2: h2 ?? this.h2,
      body: body ?? this.body,
      small: small ?? this.small,
      caption: caption ?? this.caption,
      mono: mono ?? this.mono,
      monoLarge: monoLarge ?? this.monoLarge,
    );
  }

  @override
  AppTypography lerp(ThemeExtension<AppTypography>? other, double t) {
    if (other is! AppTypography) {
      return this;
    }
    return t < 0.5 ? this : other;
  }
}
