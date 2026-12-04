import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/profile/domain/user_profile.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_repository.g.dart';

abstract class ProfileRepository {
  UserProfile initial();

  Future<Result<Unit>> signOut();

  Future<Result<Unit>> deleteAccount();
}

final class FixtureProfileRepository implements ProfileRepository {
  const FixtureProfileRepository();

  @override
  UserProfile initial() {
    return const UserProfile(
      displayName: 'Jayish',
      kcalTarget: 2200,
      proteinG: 140,
      carbsG: 245,
      fatG: 61,
      shareMode: 'full',
      weightKg: 74.6,
      heightCm: 175,
      goal: 'lose',
    );
  }

  @override
  Future<Result<Unit>> signOut() async {
    return const Failure('Backend not connected');
  }

  @override
  Future<Result<Unit>> deleteAccount() async {
    return const Failure('Backend not connected');
  }
}

/// Fixture seam. Claude Code replaces this body with the profiles table.
@Riverpod(keepAlive: true)
ProfileRepository profileRepository(Ref ref) =>
    const FixtureProfileRepository();
