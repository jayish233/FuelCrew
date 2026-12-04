import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_card.dart';
import 'package:fuelcrew/features/onboarding/domain/onboarding_draft.dart';
import 'package:fuelcrew/features/onboarding/presentation/onboarding_controller.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';

class BodyStep extends ConsumerWidget {
  const BodyStep({required this.draft, super.key});

  final OnboardingDraft draft;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(onboardingControllerProvider.notifier);
    return ListView(
      children: [
        Text('Body stats', style: context.type.h1),
        const SizedBox(height: AppSpace.s16),
        ChoiceStep(
          title: 'Sex',
          options: Sex.values.map((item) => item.label).toList(),
          selected: draft.sex.index,
          onChanged: (index) => notifier.setSex(Sex.values[index]),
        ),
        NumberRow(
          label: 'Age',
          value: '${draft.ageYears}',
          onMinus: () => notifier.setAge(draft.ageYears - 1),
          onPlus: () => notifier.setAge(draft.ageYears + 1),
        ),
        NumberRow(
          label: 'Height cm',
          value: '${draft.heightCm.round()}',
          onMinus: () => notifier.setHeight(draft.heightCm - 1),
          onPlus: () => notifier.setHeight(draft.heightCm + 1),
        ),
        NumberRow(
          label: 'Weight kg',
          value: draft.weightKg.toStringAsFixed(1),
          onMinus: () => notifier.setWeight(draft.weightKg - 0.5),
          onPlus: () => notifier.setWeight(draft.weightKg + 0.5),
        ),
      ],
    );
  }
}

class ChoiceStep extends StatelessWidget {
  const ChoiceStep({
    required this.title,
    required this.options,
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final String title;
  final List<String> options;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.type.h1),
        const SizedBox(height: AppSpace.s16),
        for (var index = 0; index < options.length; index++) ...[
          AppButton(
            label: options[index],
            variant: index == selected
                ? AppButtonVariant.accent
                : AppButtonVariant.outline,
            onPressed: () => onChanged(index),
          ),
          const SizedBox(height: AppSpace.s8),
        ],
      ],
    );
  }
}

class NumberRow extends StatelessWidget {
  const NumberRow({
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
    super.key,
  });

  final String label;
  final String value;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.s12),
      child: Row(
        children: [
          Expanded(child: Text(label, style: context.type.body)),
          AppButton(
            label: '−',
            expand: false,
            variant: AppButtonVariant.outline,
            onPressed: onMinus,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.s12),
            child: Text(value, style: context.type.monoLarge),
          ),
          AppButton(
            label: '+',
            expand: false,
            variant: AppButtonVariant.outline,
            onPressed: onPlus,
          ),
        ],
      ),
    );
  }
}

class TargetSummary extends StatelessWidget {
  const TargetSummary({required this.targets, super.key});

  final NutritionTargets targets;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ListView(
      children: [
        Text('Your targets', style: context.type.h1),
        const SizedBox(height: AppSpace.s16),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${formatCount(targets.kcal)} kcal',
                style: context.type.display,
              ),
              const SizedBox(height: AppSpace.s8),
              Text(
                'P ${targets.proteinG}g · C ${targets.carbsG}g · F ${targets.fatG}g',
                style: context.type.body,
              ),
              if (targets.belowBmr) ...[
                const SizedBox(height: AppSpace.s12),
                Text(
                  'This is under your BMR. Eat at least that much.',
                  style: context.type.small.copyWith(color: colors.warning),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
