import 'package:fuelcrew/core/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_repository.g.dart';

abstract class AuthRepository {
  Future<Result<Unit>> signInWithGoogle();

  Future<Result<Unit>> sendMagicLink(String email);
}

final class FixtureAuthRepository implements AuthRepository {
  const FixtureAuthRepository();

  @override
  Future<Result<Unit>> signInWithGoogle() async {
    return const Failure('Backend not connected');
  }

  @override
  Future<Result<Unit>> sendMagicLink(String email) async {
    if (email.trim().isEmpty) {
      return const Failure('Enter an email');
    }
    return const Failure('Backend not connected');
  }
}

/// Fixture seam. Claude Code replaces this body with Supabase Auth.
@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => const FixtureAuthRepository();
