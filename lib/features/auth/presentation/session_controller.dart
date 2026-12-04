import 'dart:async';

import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/auth/data/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_controller.g.dart';

enum SessionStatus { loading, signedOut, needsOnboarding, ready }

/// Where the router may send the user, derived from auth + body stats.
@Riverpod(keepAlive: true)
class SessionController extends _$SessionController {
  @override
  SessionStatus build() {
    final repo = ref.watch(authRepositoryProvider);
    final sub = repo.signedInChanges.listen(
      (_) => unawaited(_refresh()),
      // Auth stream errors (e.g. a failed token refresh while offline) must not
      // crash; re-read the session so the router reflects what is left.
      onError: (Object _) => unawaited(_refresh()),
    );
    ref.onDispose(sub.cancel);
    return SessionStatus.loading;
  }

  /// Call after onboarding is saved; avoids re-querying `profiles`.
  void markOnboarded() => state = SessionStatus.ready;

  Future<void> _refresh() async {
    final repo = ref.read(authRepositoryProvider);
    if (!repo.isSignedIn) {
      state = SessionStatus.signedOut;
      return;
    }
    final stats = await repo.hasBodyStats();
    // A sign-out may have landed while the query ran.
    if (!repo.isSignedIn) {
      state = SessionStatus.signedOut;
      return;
    }
    state = switch (stats) {
      Success(value: true) => SessionStatus.ready,
      // On a failed lookup, onboarding is the safe place to land.
      Success() || Failure() => SessionStatus.needsOnboarding,
    };
  }
}
