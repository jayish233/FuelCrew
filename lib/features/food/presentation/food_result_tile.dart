import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_badge.dart';
import 'package:fuelcrew/features/food/domain/food_item.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class FoodResultTile extends StatelessWidget {
  const FoodResultTile({
    required this.food,
    required this.selected,
    required this.onTap,
    required this.onStar,
    this.onEdit,
    super.key,
  });

  final FoodItem food;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onStar;

  /// Shown as a pencil for the user's own custom foods.
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.s8),
      child: Material(
        color: colors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(color: selected ? colors.accent : colors.border),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Padding(
            padding: const EdgeInsets.all(AppSpace.s16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(food.name, style: context.type.h2),
                      const SizedBox(height: AppSpace.s8),
                      if (selected)
                        _MacroBadges(food: food)
                      else
                        Text(food.subtitle ?? '', style: context.type.small),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      formatCount(food.kcalPer100g),
                      style: context.type.monoLarge,
                    ),
                    if (selected)
                      Text('kcal / 100 g', style: context.type.small),
                  ],
                ),
                const SizedBox(width: AppSpace.s4),
                if (onEdit case final onEdit?)
                  IconButton(
                    onPressed: onEdit,
                    tooltip: 'Edit food',
                    constraints: const BoxConstraints.tightFor(
                      width: AppSize.touch,
                      height: AppSize.touch,
                    ),
                    icon: Icon(
                      LucideIcons.pencil,
                      size: AppSize.icon,
                      color: colors.mutedForeground,
                    ),
                  ),
                _Star(on: food.favorite, onPressed: onStar),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Star extends StatelessWidget {
  const _Star({required this.on, required this.onPressed});

  final bool on;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return IconButton(
      onPressed: onPressed,
      tooltip: on ? 'Remove from favorites' : 'Add to favorites',
      constraints: const BoxConstraints.tightFor(
        width: AppSize.touch,
        height: AppSize.touch,
      ),
      icon: Icon(
        // Lucide has no filled star; the starred state is the brighter color.
        LucideIcons.star,
        size: AppSize.icon,
        color: on ? colors.foreground : colors.mutedForeground,
      ),
    );
  }
}

class _MacroBadges extends StatelessWidget {
  const _MacroBadges({required this.food});

  final FoodItem food;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Wrap(
      spacing: AppSpace.s4,
      children: [
        AppBadge(
          label: 'P ${formatMacro(food.proteinPer100g)}g',
          color: colors.protein,
        ),
        AppBadge(
          label: 'C ${formatMacro(food.carbsPer100g)}g',
          color: colors.carbs,
        ),
        AppBadge(
          label: 'F ${formatMacro(food.fatPer100g)}g',
          color: colors.fat,
        ),
      ],
    );
  }
}
