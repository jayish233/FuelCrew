import 'package:fuelcrew/app/env.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_repository.g.dart';

abstract class AuthRepository {
  bool get isSignedIn;

  /// Emits on sign-in and sign-out only (token refreshes are filtered out).
  Stream<bool> get signedInChanges;

  /// Whether the signed-in user's profile already has body stats.
  Future<Result<bool>> hasBodyStats();

  Future<Result<Unit>> signInWithGoogle();

  Future<Result<Unit>> sendMagicLink(String email);

  Future<Result<Unit>> signOut();
}

/// Used when `.env.json` is absent: always signed in, never gated.
final class FixtureAuthRepository implements AuthRepository {
  const FixtureAuthRepository();

  @override
  bool get isSignedIn => true;

  @override
  Stream<bool> get signedInChanges => Stream.value(true);

  @override
  Future<Result<bool>> hasBodyStats() async => const Success(true);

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

  @override
  Future<Result<Unit>> signOut() async {
    return const Failure('Backend not connected');
  }
}

final class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);

  final SupabaseClient _client;

  /// Must match `additional_redirect_urls` in supabase/config.toml and the
  /// URL scheme in Info.plist / AndroidManifest.xml.
  static const redirectUrl = 'fuelcrew://login-callback';

  @override
  bool get isSignedIn => _client.auth.currentSession != null;

  @override
  Stream<bool> get signedInChanges =>
      _client.auth.onAuthStateChange.map((s) => s.session != null).distinct();

  @override
  Future<Result<bool>> hasBodyStats() => _guard(() async {
    final user = _client.auth.currentUser;
    if (user == null) {
      return false;
    }
    final row = await _client
        .from('profiles')
        .select('height_cm')
        .eq('id', user.id)
        .maybeSingle();
    return row?['height_cm'] != null;
  });

  @override
  Future<Result<Unit>> signInWithGoogle() => _guard(() async {
    final opened = await _client.auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: redirectUrl,
    );
    if (!opened) {
      throw const AuthException('Could not open Google sign-in');
    }
    return unit;
  });

  @override
  Future<Result<Unit>> sendMagicLink(String email) {
    if (email.trim().isEmpty) {
      return Future.value(const Failure('Enter an email'));
    }
    return _guard(() async {
      await _client.auth.signInWithOtp(
        email: email.trim(),
        emailRedirectTo: redirectUrl,
      );
      return unit;
    });
  }

  @override
  Future<Result<Unit>> signOut() => _guard(() async {
    await _client.auth.signOut();
    return unit;
  });

  Future<Result<T>> _guard<T>(Future<T> Function() run) async {
    try {
      return Success(await run());
    } on AuthException catch (e) {
      return Failure(e.message);
    } on PostgrestException catch (e) {
      return Failure(e.message);
    } on Exception {
      return const Failure('Network error. Try again.');
    }
  }
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => Env.hasSupabase
    ? SupabaseAuthRepository(Supabase.instance.client)
    : const FixtureAuthRepository();
