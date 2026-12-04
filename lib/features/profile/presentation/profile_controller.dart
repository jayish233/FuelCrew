import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/auth/data/auth_repository.dart';
import 'package:fuelcrew/features/profile/data/profile_repository.dart';
import 'package:fuelcrew/features/profile/domain/user_profile.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_controller.g.dart';

@Riverpod(keepAlive: true)
class ProfileController extends _$ProfileController {
  @override
  UserProfile build() => ref.watch(profileRepositoryProvider).initial();

  void setShareMode(String shareMode) {
    state = state.copyWith(shareMode: shareMode);
  }

  void applyTargets({
    required String name,
    required NutritionInput input,
    required NutritionTargets targets,
  }) {
    state = state.copyWith(
      displayName: name,
      kcalTarget: targets.kcal,
      proteinG: targets.proteinG,
      carbsG: targets.carbsG,
      fatG: targets.fatG,
      weightKg: input.weightKg,
      heightCm: input.heightCm.round(),
      goal: input.goal.name,
    );
  }

  Future<String?> signOut() async {
    final result = await ref.read(authRepositoryProvider).signOut();
    return switch (result) {
      Success() => null,
      Failure(:final message) => message,
    };
  }

  Future<String?> deleteAccount() async {
    final result = await ref.read(profileRepositoryProvider).deleteAccount();
    return switch (result) {
      Success() => null,
      Failure(:final message) => message,
    };
  }
}
