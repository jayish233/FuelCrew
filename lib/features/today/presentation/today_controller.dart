import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/auth/presentation/session_controller.dart';
import 'package:fuelcrew/features/today/data/today_repository.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'today_controller.g.dart';

@Riverpod(keepAlive: true)
class TodayController extends _$TodayController {
  @override
  TodayData build() {
    // Re-subscribe on sign-in / sign-out so each user sees only their day.
    ref.watch(
      sessionControllerProvider.select(
        (s) => s == SessionStatus.needsOnboarding || s == SessionStatus.ready,
      ),
    );
    final now = DateTime.now();
    // shortcut: the day is fixed when this builds; past midnight the app
    // shows yesterday until the next restart or sign-in.
    final day = DateTime(now.year, now.month, now.day);
    final sub = ref
        .watch(todayRepositoryProvider)
        .watchDay(day)
        .listen((data) => state = data);
    ref.onDispose(sub.cancel);
    return TodayData(
      date: day,
      streakDays: 0,
      waterGlasses: 0,
      waterGoal: waterGoal,
      logs: const [],
    );
  }

  /// Returns a message to toast, or null on success.
  Future<String?> addGlass() async {
    final glasses = state.waterGlasses + 1;
    // Optimistic, so two quick taps count twice before Drift re-emits.
    state = state.copyWith(waterGlasses: glasses);
    final result = await ref
        .read(todayRepositoryProvider)
        .setWater(state.date, glasses);
    if (result case Failure(:final message)) {
      state = state.copyWith(waterGlasses: glasses - 1);
      return message;
    }
    return null;
  }

  Future<String?> addLog(FoodLog log) => addLogs([log]);

  /// Returns a message to toast, or null on success.
  Future<String?> addLogs(List<FoodLog> logs) async {
    final result = await ref.read(todayRepositoryProvider).addLogs(logs);
    return switch (result) {
      Success() => null,
      Failure(:final message) => message,
    };
  }
}
