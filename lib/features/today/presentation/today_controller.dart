import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/auth/presentation/session_controller.dart';
import 'package:fuelcrew/features/today/data/today_repository.dart';
import 'package:fuelcrew/features/today/domain/food_log.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'today_controller.g.dart';

@Riverpod(keepAlive: true)
class TodayController extends _$TodayController {
  StreamSubscription<TodayData>? _sub;
  late DateTime _day;

  /// True while the day on screen is the real current day, so app resume
  /// after midnight can roll over to the new day.
  bool _followingToday = true;

  @override
  TodayData build() {
    // Re-subscribe on sign-in / sign-out so each user sees only their day.
    ref.watch(
      sessionControllerProvider.select(
        (s) => s == SessionStatus.needsOnboarding || s == SessionStatus.ready,
      ),
    );
    _day = dateOnly(DateTime.now());
    _followingToday = true;
    ref.onDispose(() => _sub?.cancel());
    _listen();
    return _empty(_day);
  }

  /// Moves to the day before the one on screen.
  void previousDay() {
    _select(
      DateTime(_day.year, _day.month, _day.day - 1),
      followToday: false,
    );
  }

  /// Moves to the day after the one on screen; never past today.
  void nextDay() {
    final next = DateTime(_day.year, _day.month, _day.day + 1);
    final today = dateOnly(DateTime.now());
    if (next.isAfter(today)) {
      return;
    }
    _select(next, followToday: next == today);
  }

  /// Jumps back to the real current day.
  void goToToday() => _select(dateOnly(DateTime.now()), followToday: true);

  /// Call on app resume: if midnight passed while viewing today, roll over.
  void refreshDay() {
    final today = dateOnly(DateTime.now());
    if (_followingToday && today != _day) {
      _select(today, followToday: true);
    }
  }

  /// Returns a message to toast, or null on success.
  Future<String?> addGlass() async {
    final date = state.date;
    final glasses = state.waterGlasses + 1;
    // Optimistic, so two quick taps count twice before Drift re-emits.
    state = state.copyWith(waterGlasses: glasses);
    final result = await ref
        .read(todayRepositoryProvider)
        .setWater(date, glasses);
    if (result case Failure(:final message)) {
      if (state.date == date) {
        state = state.copyWith(waterGlasses: glasses - 1);
      }
      return message;
    }
    return null;
  }

  /// Returns a message to toast, or null on success.
  Future<String?> addLogs(List<FoodLog> logs) async {
    final result = await ref.read(todayRepositoryProvider).addLogs(logs);
    return switch (result) {
      Success() => null,
      Failure(:final message) => message,
    };
  }

  /// Returns a message to toast, or null on success.
  Future<String?> updateLog(FoodLog log) async {
    final result = await ref.read(todayRepositoryProvider).updateLog(log);
    return switch (result) {
      Success() => null,
      Failure(:final message) => message,
    };
  }

  /// Returns a message to toast, or null on success.
  Future<String?> deleteLog(FoodLog log) async {
    final result = await ref.read(todayRepositoryProvider).deleteLog(log);
    return switch (result) {
      Success() => null,
      Failure(:final message) => message,
    };
  }

  void _select(DateTime day, {required bool followToday}) {
    final date = dateOnly(day);
    if (date == _day && followToday == _followingToday) {
      return;
    }
    _day = date;
    _followingToday = followToday;
    state = _empty(date);
    _listen();
  }

  void _listen() {
    unawaited(_sub?.cancel());
    final day = _day;
    _sub = ref
        .read(todayRepositoryProvider)
        .watchDay(day)
        .listen((data) {
          if (_day == day) {
            state = data;
          }
        });
  }

  TodayData _empty(DateTime day) => TodayData(
    date: day,
    streakDays: 0,
    waterGlasses: 0,
    waterGoal: waterGoal,
    logs: const [],
  );
}
