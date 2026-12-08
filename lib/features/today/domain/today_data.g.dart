// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'today_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TodayData _$TodayDataFromJson(Map<String, dynamic> json) => _TodayData(
  date: DateTime.parse(json['date'] as String),
  streakDays: (json['streakDays'] as num).toInt(),
  waterGlasses: (json['waterGlasses'] as num).toInt(),
  waterGoal: (json['waterGoal'] as num).toInt(),
  logs: (json['logs'] as List<dynamic>)
      .map((e) => FoodLog.fromJson(e as Map<String, dynamic>))
      .toList(),
  recentDaysKcal:
      (json['recentDaysKcal'] as List<dynamic>?)
          ?.map((e) => (e as num?)?.toDouble())
          .toList() ??
      const <double?>[],
  recentLogs:
      (json['recentLogs'] as List<dynamic>?)
          ?.map((e) => FoodLog.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <FoodLog>[],
);

Map<String, dynamic> _$TodayDataToJson(_TodayData instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'streakDays': instance.streakDays,
      'waterGlasses': instance.waterGlasses,
      'waterGoal': instance.waterGoal,
      'logs': instance.logs,
      'recentDaysKcal': instance.recentDaysKcal,
      'recentLogs': instance.recentLogs,
    };
