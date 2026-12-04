import 'package:freezed_annotation/freezed_annotation.dart';

part 'progress_snapshot.freezed.dart';
part 'progress_snapshot.g.dart';

enum ProgressRange { week, month, all }

@freezed
abstract class DayBar with _$DayBar {
  const factory DayBar({
    required String label,
    required double kcal,
    required bool overGoal,
    required bool isToday,
  }) = _DayBar;

  factory DayBar.fromJson(Map<String, Object?> json) => _$DayBarFromJson(json);
}

@freezed
abstract class ProgressSnapshot with _$ProgressSnapshot {
  const factory ProgressSnapshot({
    required int adherencePercent,
    required int avgKcal,
    required int avgProtein,
    required double weightKg,
    required String weightDeltaLabel,
    required int kcalGoal,
    required List<double> weightSeries,
    required List<double> weightAverage,
    required List<DayBar> days,
  }) = _ProgressSnapshot;

  factory ProgressSnapshot.fromJson(Map<String, Object?> json) =>
      _$ProgressSnapshotFromJson(json);
}
