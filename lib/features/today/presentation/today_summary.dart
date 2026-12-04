import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/core/widgets/calorie_ring.dart';
import 'package:fuelcrew/core/widgets/macro_bar.dart';
import 'package:fuelcrew/features/profile/domain/user_profile.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';

class TodaySummary extends StatelessWidget {
  const TodaySummary({required this.today, required this.profile, super.key});

  final TodayData today;
  final UserProfile profile;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              CalorieRing(eaten: today.kcalEaten, goal: profile.kcalTarget),
              const SizedBox(width: AppSpace.s12),
              Expanded(
                child: Column(
                  children: [
                    _Stat(label: 'Eaten', value: formatCount(today.kcalEaten)),
                    _Stat(
                      label: 'Goal',
                      value: formatCount(profile.kcalTarget),
                    ),
                    const _Stat(label: 'Burned (est.)', value: '—'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpace.s20),
          Row(
            children: [
              Expanded(
                child: MacroBar(
                  label: 'Protein',
                  eaten: today.proteinEaten,
                  target: profile.proteinG,
                  color: colors.protein,
                ),
              ),
              const SizedBox(width: AppSpace.s12),
              Expanded(
                child: MacroBar(
                  label: 'Carbs',
                  eaten: today.carbsEaten,
                  target: profile.carbsG,
                  color: colors.carbs,
                ),
              ),
              const SizedBox(width: AppSpace.s12),
              Expanded(
                child: MacroBar(
                  label: 'Fat',
                  eaten: today.fatEaten,
                  target: profile.fatG,
                  color: colors.fat,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpace.s4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: context.type.small)),
          Text(value, style: context.type.monoLarge),
        ],
      ),
    );
  }
}
