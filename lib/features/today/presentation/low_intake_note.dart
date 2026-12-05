import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Gentle floor warning (PRD §8): shown after [lowIntakeDays] logged days
/// under BMR. Amber, never red, and never framed as an achievement.
class LowIntakeNote extends StatelessWidget {
  const LowIntakeNote({required this.bmr, super.key});

  final double bmr;

  @override
  Widget build(BuildContext context) {
    final warning = context.colors.warning;
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(LucideIcons.triangleAlert, color: warning, size: AppSize.icon),
          const SizedBox(width: AppSpace.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Running low for $lowIntakeDays days',
                  style: context.type.body.copyWith(color: warning),
                ),
                const SizedBox(height: AppSpace.s4),
                Text(
                  'You have eaten under your resting burn of about '
                  '${formatCount(bmr)} kcal each day. Your body needs at least '
                  'this to recover, so try adding a proper meal today.',
                  style: context.type.small,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
