import 'package:fuelcrew/features/onboarding/domain/onboarding_draft.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'onboarding_controller.g.dart';

@riverpod
class OnboardingController extends _$OnboardingController {
  @override
  OnboardingDraft build() => const OnboardingDraft();

  void setName(String name) => state = state.copyWith(name: name);

  void setSex(Sex sex) => state = state.copyWith(sex: sex);

  void setAge(int ageYears) => state = state.copyWith(ageYears: ageYears);

  void setHeight(double heightCm) => state = state.copyWith(heightCm: heightCm);

  void setWeight(double weightKg) => state = state.copyWith(weightKg: weightKg);

  void setActivity(ActivityLevel activity) =>
      state = state.copyWith(activity: activity);

  void setGoal(Goal goal) => state = state.copyWith(goal: goal);

  void next() {
    if (state.step < 4) {
      state = state.copyWith(step: state.step + 1);
    }
  }

  void back() {
    if (state.step > 0) {
      state = state.copyWith(step: state.step - 1);
    }
  }
}
