import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/app/theme/tokens.dart';
import 'package:fuelcrew/core/theme_context.dart';
import 'package:fuelcrew/core/widgets/app_button.dart';
import 'package:fuelcrew/core/widgets/app_input.dart';
import 'package:fuelcrew/core/widgets/app_toast.dart';
import 'package:fuelcrew/features/auth/presentation/session_controller.dart';
import 'package:fuelcrew/features/onboarding/presentation/onboarding_controller.dart';
import 'package:fuelcrew/features/onboarding/presentation/onboarding_steps.dart';
import 'package:fuelcrew/features/profile/presentation/profile_controller.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final TextEditingController _name = TextEditingController(
    text: 'Jayish',
  );

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(onboardingControllerProvider);
    final targets = calculateTargets(draft.input);
    final last = draft.step == 4;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpace.screen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Step ${draft.step + 1} of 5', style: context.type.caption),
              const SizedBox(height: AppSpace.s12),
              Expanded(child: _body(targets)),
              Row(
                children: [
                  if (draft.step > 0)
                    Expanded(
                      child: AppButton(
                        label: 'Back',
                        variant: AppButtonVariant.outline,
                        onPressed: () {
                          ref
                              .read(onboardingControllerProvider.notifier)
                              .back();
                        },
                      ),
                    ),
                  if (draft.step > 0) const SizedBox(width: AppSpace.s8),
                  Expanded(
                    child: AppButton(
                      label: last ? 'Start logging' : 'Continue',
                      variant: AppButtonVariant.accent,
                      onPressed: () => _continue(last, targets),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(NutritionTargets targets) {
    final draft = ref.watch(onboardingControllerProvider);
    final notifier = ref.read(onboardingControllerProvider.notifier);
    return switch (draft.step) {
      0 => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('What should we call you?', style: context.type.h1),
          const SizedBox(height: AppSpace.s16),
          AppInput(controller: _name, hint: 'Name'),
        ],
      ),
      1 => BodyStep(draft: draft),
      2 => ChoiceStep(
        title: 'Activity level',
        options: ActivityLevel.values.map((item) => item.label).toList(),
        selected: draft.activity.index,
        onChanged: (index) => notifier.setActivity(ActivityLevel.values[index]),
      ),
      3 => ChoiceStep(
        title: 'Goal',
        options: Goal.values.map((item) => item.label).toList(),
        selected: draft.goal.index,
        onChanged: (index) => notifier.setGoal(Goal.values[index]),
      ),
      _ => TargetSummary(targets: targets),
    };
  }

  Future<void> _continue(bool last, NutritionTargets targets) async {
    final notifier = ref.read(onboardingControllerProvider.notifier);
    if (!last) {
      if (ref.read(onboardingControllerProvider).step == 0) {
        final typed = _name.text.trim();
        notifier.setName(typed.isEmpty ? 'Jayish' : typed);
      }
      notifier.next();
      return;
    }
    final draft = ref.read(onboardingControllerProvider);
    final message = await ref
        .read(profileControllerProvider.notifier)
        .saveOnboarding(name: draft.name, input: draft.input, targets: targets);
    if (!mounted) {
      return;
    }
    if (message != null) {
      showAppToast(context, message);
      return;
    }
    ref.read(sessionControllerProvider.notifier).markOnboarded();
    context.go('/today');
  }
}
