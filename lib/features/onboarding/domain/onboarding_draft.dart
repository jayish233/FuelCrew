import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';

part 'onboarding_draft.freezed.dart';

@freezed
abstract class OnboardingDraft with _$OnboardingDraft {
  const factory OnboardingDraft({
    @Default(0) int step,
    @Default('Jayish') String name,
    @Default(Sex.male) Sex sex,
    @Default(28) int ageYears,
    @Default(175) double heightCm,
    @Default(74.6) double weightKg,
    @Default(ActivityLevel.moderate) ActivityLevel activity,
    @Default(Goal.lose) Goal goal,
  }) = _OnboardingDraft;

  const OnboardingDraft._();

  NutritionInput get input => NutritionInput(
    sex: sex,
    ageYears: ageYears,
    heightCm: heightCm,
    weightKg: weightKg,
    activity: activity,
    goal: goal,
  );
}
