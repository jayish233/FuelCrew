// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_snapshot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DayBar _$DayBarFromJson(Map<String, dynamic> json) => _DayBar(
  label: json['label'] as String,
  kcal: (json['kcal'] as num).toDouble(),
  overGoal: json['overGoal'] as bool,
  isToday: json['isToday'] as bool,
);

Map<String, dynamic> _$DayBarToJson(_DayBar instance) => <String, dynamic>{
  'label': instance.label,
  'kcal': instance.kcal,
  'overGoal': instance.overGoal,
  'isToday': instance.isToday,
};

_ProgressSnapshot _$ProgressSnapshotFromJson(Map<String, dynamic> json) =>
    _ProgressSnapshot(
      adherencePercent: (json['adherencePercent'] as num).toInt(),
      avgKcal: (json['avgKcal'] as num).toInt(),
      avgProtein: (json['avgProtein'] as num).toInt(),
      weightKg: (json['weightKg'] as num).toDouble(),
      weightDeltaLabel: json['weightDeltaLabel'] as String,
      kcalGoal: (json['kcalGoal'] as num).toInt(),
      weightSeries: (json['weightSeries'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      weightAverage: (json['weightAverage'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      days: (json['days'] as List<dynamic>)
          .map((e) => DayBar.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProgressSnapshotToJson(_ProgressSnapshot instance) =>
    <String, dynamic>{
      'adherencePercent': instance.adherencePercent,
      'avgKcal': instance.avgKcal,
      'avgProtein': instance.avgProtein,
      'weightKg': instance.weightKg,
      'weightDeltaLabel': instance.weightDeltaLabel,
      'kcalGoal': instance.kcalGoal,
      'weightSeries': instance.weightSeries,
      'weightAverage': instance.weightAverage,
      'days': instance.days,
    };
