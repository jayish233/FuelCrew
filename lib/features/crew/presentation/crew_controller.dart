import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/auth/presentation/session_controller.dart';
import 'package:fuelcrew/features/crew/data/crew_repository.dart';
import 'package:fuelcrew/features/crew/domain/crew_snapshot.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'crew_controller.g.dart';

/// The signed-in user's crew; `null` data means they are not in one yet.
@Riverpod(keepAlive: true)
class CrewController extends _$CrewController {
  @override
  Future<CrewSnapshot?> build() async {
    // Reload on sign-in / sign-out so a new user never sees the last crew.
    final active = ref.watch(
      sessionControllerProvider.select(
        (s) => s == SessionStatus.needsOnboarding || s == SessionStatus.ready,
      ),
    );
    if (!active) {
      return await Completer<CrewSnapshot?>().future;
    }
    final result = await ref.read(crewRepositoryProvider).load();
    return switch (result) {
      Success(:final value) => value,
      Failure(:final message) => throw Exception(message),
    };
  }

  /// Returns a message to toast, or null on success.
  Future<String?> create(String name) =>
      _thenReload(ref.read(crewRepositoryProvider).createCrew(name.trim()));

  Future<String?> join(String code) =>
      _thenReload(ref.read(crewRepositoryProvider).joinCrew(code.trim()));

  Future<String?> leave() =>
      _thenReload(ref.read(crewRepositoryProvider).leaveCrew());

  /// Always returns a message to toast: the confirmation or the reason.
  Future<String> nudge(CrewMember member) async {
    final result = await ref.read(crewRepositoryProvider).nudge(member.id);
    if (result case Failure(:final message)) {
      return message;
    }
    // Reload so the new nudge shows in the activity feed.
    ref.invalidateSelf();
    await future.catchError((_) => null);
    return 'Nudged ${member.name}';
  }

  Future<String?> _thenReload(Future<Result<Unit>> action) async {
    if (await action case Failure(:final message)) {
      return message;
    }
    ref.invalidateSelf();
    await future.catchError((_) => null);
    return null;
  }
}
