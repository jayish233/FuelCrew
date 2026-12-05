import 'package:fuelcrew/app/env.dart';
import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/core/result.dart';
import 'package:fuelcrew/features/crew/domain/consistency.dart';
import 'package:fuelcrew/features/crew/domain/crew_snapshot.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'crew_repository.g.dart';

abstract class CrewRepository {
  /// The caller's crew, or null when they have not created or joined one.
  Future<Result<CrewSnapshot?>> load();

  /// Any signed-in user may create a crew; they become its owner.
  Future<Result<Unit>> createCrew(String name);

  Future<Result<Unit>> joinCrew(String code);

  /// Leaves the crew; ownership passes on, an empty crew is deleted.
  Future<Result<Unit>> leaveCrew();

  /// One nudge per crewmate per day; the second returns the limit message.
  Future<Result<Unit>> nudge(String memberId);
}

final class FixtureCrewRepository implements CrewRepository {
  const FixtureCrewRepository();

  @override
  Future<Result<CrewSnapshot?>> load() async => const Success(_fixtureCrew);

  @override
  Future<Result<Unit>> createCrew(String name) async =>
      const Failure('Backend not connected');

  @override
  Future<Result<Unit>> joinCrew(String code) async =>
      const Failure('Backend not connected');

  @override
  Future<Result<Unit>> leaveCrew() async =>
      const Failure('Backend not connected');

  @override
  Future<Result<Unit>> nudge(String memberId) async => const Success(unit);
}

const _fixtureCrew = CrewSnapshot(
  name: 'Gym Bros',
  inviteCode: 'K7Q2XP',
  members: [
    CrewMember(
      id: 'riya',
      name: 'Riya',
      initials: 'RI',
      rank: 1,
      score: 96,
      detail: '7/7 days · protein hit 6×',
      needsNudge: false,
      isYou: false,
    ),
    CrewMember(
      id: 'you',
      name: 'You',
      initials: 'JS',
      rank: 2,
      score: 88,
      detail: '6/7 days · protein hit 5×',
      needsNudge: false,
      isYou: true,
    ),
    CrewMember(
      id: 'arjun',
      name: 'Arjun',
      initials: 'AR',
      rank: 3,
      score: 74,
      detail: '5/7 days · protein hit 4×',
      needsNudge: false,
      isYou: false,
    ),
    CrewMember(
      id: 'karan',
      name: 'Karan',
      initials: 'KA',
      rank: 4,
      score: 41,
      detail: "2/7 days · hasn't logged today",
      needsNudge: true,
      isYou: false,
    ),
  ],
  activity: [
    CrewActivity(
      id: 'act-1',
      text: 'Arjun hit his protein goal',
      timeLabel: '2 h ago',
      tone: 'protein',
    ),
    CrewActivity(
      id: 'act-2',
      text: 'Riya is on a 21-day streak',
      timeLabel: 'This morning',
      tone: 'accent',
    ),
    CrewActivity(
      id: 'act-3',
      text: 'You nudged Karan to log lunch',
      timeLabel: 'Yesterday',
      tone: 'muted',
    ),
  ],
);

final class SupabaseCrewRepository implements CrewRepository {
  SupabaseCrewRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<Result<CrewSnapshot?>> load() => _guard((uid) async {
    // RLS returns only the caller's crew (one per user).
    final crew = await _client
        .from('crews')
        .select('name, invite_code')
        .maybeSingle();
    if (crew == null) {
      return null;
    }
    final members = await _client
        .from('crew_members')
        .select('user_id, role')
        .order('joined_at', ascending: true);
    // Name and avatar only: crewmates cannot read each other's profiles.
    final profiles = await _client.rpc<List<dynamic>>('crew_profiles');
    final names = {
      for (final p in profiles.cast<Map<String, dynamic>>())
        p['id'] as String: (p['display_name'] as String?) ?? '',
    };
    // RLS returns only own + crewmates' rows; one row per logged day.
    // shortcut: streaks look back one year; widen the window if anyone gets close.
    final now = DateTime.now();
    final summaries = await _client
        .from('daily_summaries')
        .select('user_id, log_date, hit_kcal, hit_protein')
        .gte('log_date', isoDay(DateTime(now.year - 1, now.month, now.day)))
        .lte('log_date', isoDay(now));
    final days = [
      for (final s in summaries)
        (
          userId: s['user_id'] as String,
          day: DateTime.parse(s['log_date'] as String),
          hitKcal: s['hit_kcal'] as bool,
          hitProtein: s['hit_protein'] as bool,
        ),
    ];
    final week = weekOf(days, now);
    final from = DateTime(
      now.year,
      now.month,
      now.day - (Consistency.windowDays - 1),
    );
    final nudges = await _client
        .from('nudges')
        .select('id, from_user, to_user, created_at')
        .gte('created_at', from.toUtc().toIso8601String())
        .order('created_at')
        .limit(20);
    String who(Object? id) => id == uid ? 'You' : names[id] ?? 'Someone';
    final ranked = rankByConsistency(
      members,
      (m) => Consistency.of(m['user_id'] as String, week),
    );
    return CrewSnapshot(
      name: crew['name'] as String,
      inviteCode: crew['invite_code'] as String,
      members: [
        for (final (i, m) in ranked.indexed)
          _member(
            m,
            rank: i + 1,
            uid: uid,
            name: names[m['user_id']] ?? '',
            week: Consistency.of(m['user_id'] as String, week),
            streak: streakOf(m['user_id'] as String, days, now),
            loggedToday: week.any(
              (d) => d.userId == m['user_id'] && isoDay(d.day) == isoDay(now),
            ),
          ),
      ],
      activity: crewFeed(
        nudges: [
          for (final n in nudges)
            (
              id: n['id'] as String,
              text:
                  '${who(n['from_user'])} nudged '
                  '${n['to_user'] == uid ? 'you' : who(n['to_user'])}',
              at: DateTime.parse(n['created_at'] as String).toLocal(),
            ),
        ],
        week: week,
        nameOf: who,
        now: now,
      ),
    );
  });

  @override
  Future<Result<Unit>> createCrew(String name) => _guard((_) async {
    await _client.rpc<String>('create_crew', params: {'p_name': name});
    return unit;
  });

  @override
  Future<Result<Unit>> joinCrew(String code) => _guard((_) async {
    // A wrong code returns null so the server can count it (10 per hour).
    final id = await _client.rpc<String?>(
      'join_crew',
      params: {'p_code': code},
    );
    if (id == null) {
      throw const _Refused('No crew with that code');
    }
    return unit;
  });

  @override
  Future<Result<Unit>> leaveCrew() => _guard((_) async {
    await _client.rpc<void>('leave_crew');
    return unit;
  });

  @override
  Future<Result<Unit>> nudge(String memberId) => _guard((_) async {
    try {
      await _client.functions.invoke('send-nudge', body: {'to': memberId});
    } on FunctionException catch (e) {
      // The function answers {error: "..."}, e.g. the 1-a-day limit (429).
      final details = e.details;
      final message = details is Map ? details['error'] : null;
      throw _Refused(message is String ? message : 'Could not send the nudge');
    }
    return unit;
  });

  static CrewMember _member(
    Map<String, dynamic> row, {
    required int rank,
    required String uid,
    required String name,
    required Consistency week,
    required int streak,
    required bool loggedToday,
  }) {
    final id = row['user_id'] as String;
    return CrewMember(
      id: id,
      name: id == uid ? 'You' : name,
      initials: initialsOf(name),
      rank: rank,
      score: week.score,
      detail: streak > 1 ? '${week.detail} · $streak-day streak' : week.detail,
      needsNudge: id != uid && !loggedToday,
      isYou: id == uid,
    );
  }

  Future<Result<T>> _guard<T>(Future<T> Function(String uid) run) async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) {
      return const Failure('Not signed in');
    }
    try {
      return Success(await run(uid));
    } on PostgrestException catch (e) {
      return Failure(e.message);
    } on _Refused catch (e) {
      return Failure(e.message);
    } on Exception {
      return const Failure('Network error. Try again.');
    }
  }
}

final class _Refused implements Exception {
  const _Refused(this.message);

  final String message;
}

@Riverpod(keepAlive: true)
CrewRepository crewRepository(Ref ref) => Env.hasSupabase
    ? SupabaseCrewRepository(Supabase.instance.client)
    : const FixtureCrewRepository();
