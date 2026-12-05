import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/auth/presentation/session_controller.dart';
import 'package:fuelcrew/features/profile/presentation/profile_controller.dart';
import 'package:fuelcrew/features/progress/data/progress_repository.dart';
import 'package:fuelcrew/features/progress/domain/progress_snapshot.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'progress_controller.g.dart';

/// The selected Week / Month / All tab.
@Riverpod(keepAlive: true)
class ProgressController extends _$ProgressController {
  @override
  ProgressRange build() => ProgressRange.week;

  void select(ProgressRange range) => state = range;

  /// Returns a message to toast, or null on success. Refreshes the charts
  /// and the weight shown on Profile.
  Future<String?> logWeight(double kg) async {
    final result = await ref.read(progressRepositoryProvider).logWeight(kg);
    if (result case Failure(:final message)) {
      return message;
    }
    ref
      ..invalidate(progressSnapshotProvider)
      ..invalidate(profileControllerProvider);
    return null;
  }
}

/// One range's charts. Reloads on sign-in / sign-out, pull-to-refresh and
/// after a weigh-in.
@riverpod
Future<ProgressSnapshot> progressSnapshot(Ref ref, ProgressRange range) async {
  final active = ref.watch(
    sessionControllerProvider.select(
      (s) => s == SessionStatus.needsOnboarding || s == SessionStatus.ready,
    ),
  );
  if (!active) {
    return await Completer<ProgressSnapshot>().future;
  }
  final result = await ref.read(progressRepositoryProvider).load(range);
  return switch (result) {
    Success(:final value) => value,
    Failure(:final message) => throw Exception(message),
  };
}
