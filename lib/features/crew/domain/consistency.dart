import 'package:fuelcrew/core/format.dart';
import 'package:fuelcrew/features/crew/domain/crew_snapshot.dart';
import 'package:fuelcrew/features/today/domain/today_data.dart';

/// One logged day from `daily_summaries`.
typedef LoggedDay = ({
  String userId,
  DateTime day,
  bool hitKcal,
  bool hitProtein,
});

/// A nudge for the activity feed, already worded.
typedef NudgeLine = ({String id, String text, DateTime at});

/// A member's week: days logged plus goals hit. Never uses calories eaten or
/// weight, so eating less cannot climb the board (PRD §4.4).
class Consistency {
  const Consistency({
    required this.daysLogged,
    required this.kcalHits,
    required this.proteinHits,
  });

  /// Counts [days] that belong to [userId] (one row per logged day).
  factory Consistency.of(String userId, Iterable<LoggedDay> days) {
    var logged = 0;
    var kcal = 0;
    var protein = 0;
    for (final day in days.where((d) => d.userId == userId)) {
      logged++;
      if (day.hitKcal) kcal++;
      if (day.hitProtein) protein++;
    }
    return Consistency(
      daysLogged: logged,
      kcalHits: kcal,
      proteinHits: protein,
    );
  }

  static const windowDays = 7;

  final int daysLogged;
  final int kcalHits;
  final int proteinHits;

  /// 0–100: each logged day, calorie hit and protein hit weighs the same.
  int get score =>
      (100 * (daysLogged + kcalHits + proteinHits) / (3 * windowDays)).round();

  String get detail =>
      '$daysLogged/$windowDays days · protein hit $proteinHits×';
}

/// Highest score first; ties go to more days logged, then to the order of
/// [members] (join order), so the board is stable.
List<T> rankByConsistency<T>(
  List<T> members,
  Consistency Function(T member) of,
) {
  final indexed = members.indexed.toList()
    ..sort((a, b) {
      final x = of(a.$2);
      final y = of(b.$2);
      return switch (y.score.compareTo(x.score)) {
        0 => switch (y.daysLogged.compareTo(x.daysLogged)) {
          0 => a.$1.compareTo(b.$1),
          final c => c,
        },
        final c => c,
      };
    });
  return [for (final (_, m) in indexed) m];
}

/// The [Consistency.windowDays] days ending [now] (today included).
List<LoggedDay> weekOf(Iterable<LoggedDay> days, DateTime now) {
  final from = isoDay(
    DateTime(now.year, now.month, now.day - (Consistency.windowDays - 1)),
  );
  final to = isoDay(now);
  return [
    for (final d in days)
      if (isoDay(d.day).compareTo(from) >= 0 &&
          isoDay(d.day).compareTo(to) <= 0)
        d,
  ];
}

/// Consecutive logged days for [userId], same rule as the Today streak.
int streakOf(String userId, Iterable<LoggedDay> days, DateTime now) =>
    streakDays({
      for (final d in days)
        if (d.userId == userId) isoDay(d.day),
    }, now);

/// Nudges plus goal highlights (one line per person-day that hit a goal),
/// newest first, at most [limit]. Highlights have no clock time, so they sort
/// at the end of their day (or now, for today).
List<CrewActivity> crewFeed({
  required List<NudgeLine> nudges,
  required Iterable<LoggedDay> week,
  required String Function(String userId) nameOf,
  required DateTime now,
  int limit = 20,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final lines = <(DateTime, CrewActivity)>[
    for (final n in nudges)
      (
        n.at,
        CrewActivity(
          id: n.id,
          text: n.text,
          timeLabel: relativeTime(n.at, now),
          tone: 'muted',
        ),
      ),
    for (final d in week)
      if (d.hitKcal || d.hitProtein)
        _highlight(d, nameOf(d.userId), today, now),
  ]..sort((a, b) => b.$1.compareTo(a.$1));
  return [for (final (_, line) in lines.take(limit)) line];
}

(DateTime, CrewActivity) _highlight(
  LoggedDay d,
  String name,
  DateTime today,
  DateTime now,
) {
  final day = DateTime(d.day.year, d.day.month, d.day.day);
  final ago = today.difference(day).inDays;
  final end = DateTime(day.year, day.month, day.day, 23, 59);
  final goal = d.hitKcal && d.hitProtein
      ? 'both daily goals'
      : d.hitProtein
      ? 'the protein goal'
      : 'the calorie goal';
  return (
    end.isAfter(now) ? now : end,
    CrewActivity(
      id: 'hit-${d.userId}-${isoDay(day)}',
      text: '$name hit $goal',
      timeLabel: switch (ago) {
        0 => 'Today',
        1 => 'Yesterday',
        _ => '$ago days ago',
      },
      tone: d.hitProtein ? 'protein' : 'accent',
    ),
  );
}
