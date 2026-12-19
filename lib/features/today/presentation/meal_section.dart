import 'package:flutter/material.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';

class MealSection extends StatelessWidget {
  const MealSection({
    required this.meal,
    required this.logs,
    required this.onAdd,
    required this.onTapLog,
    super.key,
  });

  final MealType meal;
  final List<FoodLog> logs;
  final VoidCallback onAdd;
  final ValueChanged<FoodLog> onTapLog;

  @override
  Widget build(BuildContext context) {
    final kcal = logs.fold<double>(0, (sum, log) => sum + log.kcal);
    return AppCard(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Text(meal.label, style: context.type.h2)),
              Text('${formatCount(kcal)} kcal', style: context.type.small),
            ],
          ),
          const SizedBox(height: AppSpace.s12),
          for (final log in logs)
            _LogRow(log: log, onTap: () => onTapLog(log)),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: onAdd,
              child: Text(
                '+ Add',
                style: context.type.body.copyWith(color: context.colors.accent),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyMealsRow extends StatelessWidget {
  const EmptyMealsRow({required this.onAdd, super.key});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: colors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.s16),
        child: SizedBox(
          height: AppSize.touch + AppSpace.s16,
          child: Row(
            children: [
              Expanded(
                child: Text('Snacks · Dinner', style: context.type.body),
              ),
              TextButton(
                onPressed: onAdd,
                child: Text(
                  '+ Add food',
                  style: context.type.body.copyWith(
                    color: colors.accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogRow extends StatelessWidget {
  const _LogRow({required this.log, required this.onTap});

  final FoodLog log;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final title = log.servingLabel.isEmpty
        ? log.label
        : '${log.label} · ${log.servingLabel}';
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.s4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSize.touch),
          child: Row(
            children: [
              Expanded(child: Text(title, style: context.type.body)),
              const SizedBox(width: AppSpace.s8),
              Text(formatCount(log.kcal), style: context.type.mono),
            ],
          ),
        ),
      ),
    );
  }
}
