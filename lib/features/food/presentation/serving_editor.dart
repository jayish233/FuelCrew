import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';

class ServingEditor extends StatelessWidget {
  const ServingEditor({
    required this.food,
    required this.servingLabel,
    required this.onSelect,
    super.key,
  });

  final FoodItem food;
  final String servingLabel;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final serving = servingFor(food, servingLabel);
    final amount = amountForGrams(
      grams: serving.grams,
      kcalPer100g: food.kcalPer100g,
      proteinPer100g: food.proteinPer100g,
      carbsPer100g: food.carbsPer100g,
      fatPer100g: food.fatPer100g,
    );
    final options = food.servings.isEmpty ? [serving] : food.servings;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${food.name} · serving', style: context.type.small),
          const SizedBox(height: AppSpace.s12),
          Wrap(
            spacing: AppSpace.s8,
            runSpacing: AppSpace.s8,
            children: [
              for (final option in options)
                _Chip(
                  label: option.label,
                  selected: option.label == serving.label,
                  onTap: () => onSelect(option.label),
                ),
            ],
          ),
          const SizedBox(height: AppSpace.s16),
          Row(
            children: [
              Text(formatCount(amount.kcal), style: context.type.display),
              const SizedBox(width: AppSpace.s8),
              Text('kcal', style: context.type.small),
              const Spacer(),
              Text(
                'P ${formatMacro(amount.proteinG)} · '
                'C ${formatMacro(amount.carbsG)} · '
                'F ${formatMacro(amount.fatG)}',
                style: context.type.small.copyWith(color: colors.foreground),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: selected ? colors.accent : colors.muted,
          borderRadius: BorderRadius.circular(AppRadius.full),
          border: Border.all(color: selected ? colors.accent : colors.border),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpace.s16,
            vertical: AppSpace.s12,
          ),
          child: Text(
            label,
            style: context.type.small.copyWith(
              color: selected ? colors.onAccent : colors.foreground,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
