/// One logged day from `daily_summaries`.
typedef LoggedDay = ({String userId, bool hitKcal, bool hitProtein});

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
