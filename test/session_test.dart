import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuelcrew/app/router.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/auth/data/auth_repository.dart';
import 'package:fuelcrew/features/auth/presentation/session_controller.dart';

final class _FakeAuth implements AuthRepository {
  final changes = StreamController<bool>.broadcast();
  bool signedIn = false;
  bool bodyStats = false;

  @override
  bool get isSignedIn => signedIn;

  @override
  Stream<bool> get signedInChanges => changes.stream;

  @override
  Future<Result<bool>> hasBodyStats() async => Success(bodyStats);

  void emit({required bool signedIn}) {
    this.signedIn = signedIn;
    changes.add(signedIn);
  }

  @override
  Future<Result<Unit>> signInWithGoogle() async => const Success(unit);

  @override
  Future<Result<Unit>> sendMagicLink(String email) async =>
      const Success(unit);

  @override
  Future<Result<Unit>> signOut() async {
    emit(signedIn: false);
    return const Success(unit);
  }
}

void main() {
  group('sessionRedirect', () {
    test('signed out goes to sign-in from anywhere', () {
      expect(sessionRedirect(SessionStatus.signedOut, '/today'), '/sign-in');
      expect(sessionRedirect(SessionStatus.signedOut, '/sign-in'), isNull);
    });

    test('missing body stats goes to onboarding', () {
      expect(
        sessionRedirect(SessionStatus.needsOnboarding, '/today'),
        '/onboarding',
      );
      expect(
        sessionRedirect(SessionStatus.needsOnboarding, '/onboarding'),
        isNull,
      );
    });

    test('ready leaves sign-in and unknown deep-link paths for Today', () {
      expect(sessionRedirect(SessionStatus.ready, '/sign-in'), '/today');
      expect(sessionRedirect(SessionStatus.ready, '/'), '/today');
      expect(sessionRedirect(SessionStatus.ready, '/crew'), isNull);
      expect(sessionRedirect(SessionStatus.ready, '/barcode'), isNull);
      expect(sessionRedirect(SessionStatus.ready, '/onboarding'), isNull);
    });

    test('loading stays put', () {
      expect(sessionRedirect(SessionStatus.loading, '/today'), isNull);
    });
  });

  test('session follows sign-in, onboarding and sign-out', () async {
    final auth = _FakeAuth();
    final container = ProviderContainer(
      overrides: [authRepositoryProvider.overrideWithValue(auth)],
    );
    addTearDown(container.dispose);
    SessionStatus read() => container.read(sessionControllerProvider);

    expect(read(), SessionStatus.loading);

    auth.emit(signedIn: false);
    await pumpEventQueue();
    expect(read(), SessionStatus.signedOut);

    auth.emit(signedIn: true);
    await pumpEventQueue();
    expect(read(), SessionStatus.needsOnboarding);

    container.read(sessionControllerProvider.notifier).markOnboarded();
    expect(read(), SessionStatus.ready);

    await auth.signOut();
    await pumpEventQueue();
    expect(read(), SessionStatus.signedOut);

    auth
      ..bodyStats = true
      ..emit(signedIn: true);
    await pumpEventQueue();
    expect(read(), SessionStatus.ready);

    // A failed token refresh arrives as a stream error and ends the session.
    auth
      ..signedIn = false
      ..changes.addError(Exception('Connection refused'));
    await pumpEventQueue();
    expect(read(), SessionStatus.signedOut);
  });
}
