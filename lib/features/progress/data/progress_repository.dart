import 'package:fuelcrew/app/env.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/progress/domain/progress_builder.dart';
import 'package:fuelcrew/features/progress/domain/progress_snapshot.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'progress_repository.g.dart';

abstract class ProgressRepository {
  Future<Result<ProgressSnapshot>> load(ProgressRange range);

  /// Today's weigh-in; a second one today replaces the first.
  Future<Result<Unit>> logWeight(double kg);
}

final class FixtureProgressRepository implements ProgressRepository {
  const FixtureProgressRepository();

  @override
  Future<Result<ProgressSnapshot>> load(ProgressRange range) async =>
      Success(switch (range) {
        ProgressRange.week => _week,
        ProgressRange.month => _month,
        ProgressRange.all => _all,
      });

  @override
  Future<Result<Unit>> logWeight(double kg) async =>
      const Failure('Backend not connected');
}

/// Reads the user's own `daily_summaries` and `weight_logs` (RLS also lets
/// crewmates' rows through, so every query filters on the user).
final class SupabaseProgressRepository implements ProgressRepository {
  SupabaseProgressRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<Result<ProgressSnapshot>> load(ProgressRange range) => _guard((
    uid,
  ) async {
    final now = DateTime.now();
    final from = fetchFrom(range, now);
    final summaries = await _client
        .from('daily_summaries')
        .select('log_date, kcal, protein_g, hit_kcal')
        .eq('user_id', uid)
        .gte('log_date', isoDay(from))
        .lte('log_date', isoDay(now));
    final weights = await _client
        .from('weight_logs')
        .select('log_date, weight_kg')
        .eq('user_id', uid)
        .gte('log_date', isoDay(DateTime(from.year, from.month, from.day - 6)))
        .lte('log_date', isoDay(now));
    final profile = await _client
        .from('profiles')
        .select('kcal_target')
        .eq('id', uid)
        .single();
    return buildProgress(
      range: range,
      now: now,
      days: [
        for (final row in summaries)
          (
            day: DateTime.parse(row['log_date'] as String),
            kcal: (row['kcal'] as num).toDouble(),
            protein: (row['protein_g'] as num).toDouble(),
            hitKcal: row['hit_kcal'] as bool,
          ),
      ],
      weights: [
        for (final row in weights)
          (
            day: DateTime.parse(row['log_date'] as String),
            kg: (row['weight_kg'] as num).toDouble(),
          ),
      ],
      kcalGoal: profile['kcal_target'] as int? ?? 0,
    );
  });

  @override
  Future<Result<Unit>> logWeight(double kg) => _guard((uid) async {
    await _client.from('weight_logs').upsert({
      'user_id': uid,
      'log_date': isoDay(DateTime.now()),
      'weight_kg': kg,
    }, onConflict: 'user_id,log_date');
    return unit;
  });

  Future<Result<T>> _guard<T>(Future<T> Function(String uid) run) async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) {
      return const Failure('Not signed in');
    }
    try {
      return Success(await run(uid));
    } on PostgrestException catch (e) {
      return Failure(e.message);
    } on Exception {
      return const Failure('Network error. Try again.');
    }
  }
}

const _week = ProgressSnapshot(
  adherencePercent: 86,
  avgKcal: 2140,
  avgProtein: 128,
  weightKg: 74.6,
  weightDeltaLabel: '−1.4 kg · 4 wks',
  kcalGoal: 2200,
  weightSeries: [76.2, 76.0, 75.8, 75.4, 75.1, 74.8, 74.4],
  weightAverage: [76.1, 76.0, 75.7, 75.3, 75.0, 74.8, 74.6],
  days: [
    DayBar(label: 'M', kcal: 2000, overGoal: false, isToday: false),
    DayBar(label: 'T', kcal: 2100, overGoal: false, isToday: false),
    DayBar(label: 'W', kcal: 2480, overGoal: true, isToday: false),
    DayBar(label: 'T', kcal: 2050, overGoal: false, isToday: false),
    DayBar(label: 'F', kcal: 1980, overGoal: false, isToday: false),
    DayBar(label: 'S', kcal: 2180, overGoal: false, isToday: false),
    DayBar(label: 'S', kcal: 900, overGoal: false, isToday: true),
  ],
);

const _month = ProgressSnapshot(
  adherencePercent: 81,
  avgKcal: 2080,
  avgProtein: 121,
  weightKg: 75.1,
  weightDeltaLabel: '−0.8 kg · 4 wks',
  kcalGoal: 2200,
  weightSeries: [76.4, 76.1, 75.9, 75.6, 75.4, 75.2, 75.0],
  weightAverage: [76.3, 76.1, 75.8, 75.6, 75.4, 75.2, 75.1],
  days: [
    DayBar(label: 'M', kcal: 1900, overGoal: false, isToday: false),
    DayBar(label: 'T', kcal: 2300, overGoal: true, isToday: false),
    DayBar(label: 'W', kcal: 2010, overGoal: false, isToday: false),
    DayBar(label: 'T', kcal: 1880, overGoal: false, isToday: false),
    DayBar(label: 'F', kcal: 2420, overGoal: true, isToday: false),
    DayBar(label: 'S', kcal: 2100, overGoal: false, isToday: false),
    DayBar(label: 'S', kcal: 1100, overGoal: false, isToday: true),
  ],
);

const _all = ProgressSnapshot(
  adherencePercent: 79,
  avgKcal: 2150,
  avgProtein: 130,
  weightKg: 76,
  weightDeltaLabel: '−2.1 kg · 12 wks',
  kcalGoal: 2200,
  weightSeries: [78.2, 77.6, 77.1, 76.6, 76.2, 75.8, 75.4],
  weightAverage: [78.0, 77.5, 77.0, 76.5, 76.1, 75.7, 76],
  days: [
    DayBar(label: 'M', kcal: 2200, overGoal: false, isToday: false),
    DayBar(label: 'T', kcal: 2150, overGoal: false, isToday: false),
    DayBar(label: 'W', kcal: 2600, overGoal: true, isToday: false),
    DayBar(label: 'T', kcal: 2000, overGoal: false, isToday: false),
    DayBar(label: 'F', kcal: 2070, overGoal: false, isToday: false),
    DayBar(label: 'S', kcal: 2310, overGoal: true, isToday: false),
    DayBar(label: 'S', kcal: 1400, overGoal: false, isToday: true),
  ],
);

@Riverpod(keepAlive: true)
ProgressRepository progressRepository(Ref ref) => Env.hasSupabase
    ? SupabaseProgressRepository(Supabase.instance.client)
    : const FixtureProgressRepository();
