import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/auth/data/auth_repository.dart';
import 'package:fuelcrew/features/auth/presentation/session_controller.dart';
import 'package:fuelcrew/features/profile/data/profile_repository.dart';
import 'package:fuelcrew/features/profile/domain/user_profile.dart';
import 'package:fuelcrew/services/nutrition_calculator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_controller.g.dart';

@Riverpod(keepAlive: true)
class ProfileController extends _$ProfileController {
  @override
  Future<UserProfile> build() async {
    // Rebuild only on sign-in / sign-out, so a new user never sees the last
    // one and markOnboarded() does not trigger a reload over fresh state.
    final active = ref.watch(
      sessionControllerProvider.select(
        (s) => s == SessionStatus.needsOnboarding || s == SessionStatus.ready,
      ),
    );
    if (!active) {
      // Stays loading until someone signs in.
      return await Completer<UserProfile>().future;
    }
    final result = await ref.read(profileRepositoryProvider).load();
    return switch (result) {
      Success(:final value) => value,
      Failure(:final message) => throw Exception(message),
    };
  }

  /// Returns a message to toast, or null on success.
  Future<String?> saveOnboarding({
    required String name,
    required NutritionInput input,
    required NutritionTargets targets,
  }) async {
    final current = state.value;
    final profile = UserProfile(
      displayName: name,
      kcalTarget: targets.kcal,
      proteinG: targets.proteinG,
      carbsG: targets.carbsG,
      fatG: targets.fatG,
      shareMode: current?.shareMode ?? 'full',
      weightKg: input.weightKg,
      heightCm: input.heightCm.round(),
      goal: input.goal.name,
      unitSystem: current?.unitSystem ?? 'metric',
      bmr: targets.bmr,
    );
    final result = await ref
        .read(profileRepositoryProvider)
        .saveOnboarding(profile, input);
    if (result case Failure(:final message)) {
      return message;
    }
    state = AsyncData(profile);
    return null;
  }

  /// Flips immediately; reverts and returns a message if the write fails.
  Future<String?> setShareMode(String shareMode) async {
    final current = state.value;
    if (current == null) {
      return null;
    }
    state = AsyncData(current.copyWith(shareMode: shareMode));
    final result = await ref
        .read(profileRepositoryProvider)
        .setShareMode(shareMode);
    if (result case Failure(:final message)) {
      state = AsyncData(current);
      return message;
    }
    return null;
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
