import 'package:fuelcrew/features/progress/domain/progress_snapshot.dart';

/// One row of the user's `daily_summaries`.
typedef SummaryDay = ({
  DateTime day,
  double kcal,
  double protein,
  bool hitKcal,
});

/// One row of the user's `weight_logs`.
typedef WeighIn = ({DateTime day, double kg});

/// Week = last 7 days, Month = last 5 weeks. All = from the first log, capped
/// at a year (the repository only fetches that far back).
const allRangeDays = 365;

/// First day of [range] ending [today]. For [ProgressRange.all] that is the
/// earliest logged day or weigh-in, at most a year back.
DateTime rangeStart(
  ProgressRange range,
  DateTime today, {
  Iterable<DateTime> logged = const [],
}) {
  final t = _date(today);
  DateTime back(int days) => DateTime(t.year, t.month, t.day - days);
  return switch (range) {
    ProgressRange.week => back(6),
    ProgressRange.month => back(34),
    ProgressRange.all => logged.fold(
      t,
      (first, d) => _date(d).isBefore(first) ? _date(d) : first,
    ),
  };
}

/// Turns the user's rows into what the Progress screen draws.
///
/// Today is still being eaten, so it is left out of the averages, adherence
/// and the weekly/monthly bars; on the Week tab it is the grey "Today" bar.
/// Adherence = logged days within ±10 % of the calorie goal (`hit_kcal`) out
/// of logged days, so a day off does not count against it.
ProgressSnapshot buildProgress({
  required ProgressRange range,
  required DateTime now,
  required List<SummaryDay> days,
  required List<WeighIn> weights,
  required int kcalGoal,
}) {
  final today = _date(now);
  final from = rangeStart(
    range,
    now,
    logged: [for (final d in days) d.day, for (final w in weights) w.day],
  );
  bool inRange(DateTime d) =>
      !_date(d).isBefore(from) && !_date(d).isAfter(today);
  final done = [
    for (final d in days)
      if (inRange(d.day) && _date(d.day).isBefore(today)) d,
  ];
  double mean(Iterable<double> xs) =>
      xs.isEmpty ? 0 : xs.reduce((a, b) => a + b) / xs.length;
  bool over(double kcal) => kcalGoal > 0 && kcal > kcalGoal * 1.1;

  DayBar bar(_Bucket b) {
    final isToday = range == ProgressRange.week && b.start == today;
    final kcal = mean([
      for (final d in isToday ? days : done)
        if (!_date(d.day).isBefore(b.start) && _date(d.day).isBefore(b.end))
          d.kcal,
    ]);
    return DayBar(
      label: b.label,
      kcal: kcal,
      overGoal: !isToday && over(kcal),
      isToday: isToday,
    );
  }

  final weighIns = [...weights]..sort((a, b) => a.day.compareTo(b.day));
  final shown = [
    for (final w in weighIns)
      if (inRange(w.day)) w,
  ];
  final average = [
    for (final w in shown)
      mean([
        for (final o in weighIns)
          if (!o.day.isAfter(w.day) && w.day.difference(o.day).inDays < 7) o.kg,
      ]),
  ];

  return ProgressSnapshot(
    adherencePercent: done.isEmpty
        ? 0
        : (100 * done.where((d) => d.hitKcal).length / done.length).round(),
    avgKcal: mean([for (final d in done) d.kcal]).round(),
    avgProtein: mean([for (final d in done) d.protein]).round(),
    weightKg: average.isEmpty ? 0 : average.last,
    weightDeltaLabel: average.length < 2
        ? ''
        : weightDelta(
            average.last - average.first,
            shown.last.day.difference(shown.first.day).inDays,
          ),
    kcalGoal: kcalGoal,
    weightSeries: [for (final w in shown) w.kg],
    weightAverage: average,
    days: [for (final b in _buckets(range, from, today)) bar(b)],
  );
}

/// "−1.4 kg · 4 wks", "+0.3 kg · 5 days".
String weightDelta(double kg, int spanDays) {
  final sign = kg < -0.05
      ? '−'
      : kg > 0.05
      ? '+'
      : '';
  final span = spanDays < 14
      ? '$spanDays ${spanDays == 1 ? 'day' : 'days'}'
      : '${(spanDays / 7).round()} wks';
  return '$sign${kg.abs().toStringAsFixed(1)} kg · $span';
}

typedef _Bucket = ({DateTime start, DateTime end, String label});

List<_Bucket> _buckets(ProgressRange range, DateTime from, DateTime today) {
  const weekdays = 'MTWTFSS';
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  DateTime plus(DateTime d, int days) =>
      DateTime(d.year, d.month, d.day + days);
  switch (range) {
    case ProgressRange.week:
      return [
        for (var i = 0; i < 7; i++)
          (
            start: plus(from, i),
            end: plus(from, i + 1),
            label: weekdays[plus(from, i).weekday - 1],
          ),
      ];
    case ProgressRange.month:
      return [
        for (var i = 0; i < 5; i++)
          (
            start: plus(from, 7 * i),
            end: plus(from, 7 * (i + 1)),
            label:
                '${plus(from, 7 * i).day} ${months[plus(from, 7 * i).month - 1]}',
          ),
      ];
    case ProgressRange.all:
      // Calendar months from the first log to now, the last 12 at most.
      final first = DateTime(from.year, from.month);
      final count =
          (today.year - first.year) * 12 + today.month - first.month + 1;
      return [
        for (var i = count > 12 ? count - 12 : 0; i < count; i++)
          (
            start: DateTime(first.year, first.month + i),
            end: DateTime(first.year, first.month + i + 1),
            label: months[DateTime(first.year, first.month + i).month - 1],
          ),
      ];
  }
}

DateTime _date(DateTime d) => DateTime(d.year, d.month, d.day);

/// For the repository: the first day of summaries to fetch. Weigh-ins need
/// 6 more days before it for the 7-day average.
DateTime fetchFrom(ProgressRange range, DateTime today) =>
    range == ProgressRange.all
    ? DateTime(today.year, today.month, today.day - (allRangeDays - 1))
    : rangeStart(range, today);
