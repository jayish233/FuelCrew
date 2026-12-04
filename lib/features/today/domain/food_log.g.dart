// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FoodLog _$FoodLogFromJson(Map<String, dynamic> json) => _FoodLog(
  id: json['id'] as String,
  clientId: json['clientId'] as String,
  logDate: DateTime.parse(json['logDate'] as String),
  meal: $enumDecode(_$MealTypeEnumMap, json['meal']),
  label: json['label'] as String,
  servingLabel: json['servingLabel'] as String,
  grams: (json['grams'] as num).toDouble(),
  kcal: (json['kcal'] as num).toDouble(),
  proteinG: (json['proteinG'] as num).toDouble(),
  carbsG: (json['carbsG'] as num).toDouble(),
  fatG: (json['fatG'] as num).toDouble(),
  source: json['source'] as String? ?? 'manual',
  foodId: json['foodId'] as String?,
  photoPath: json['photoPath'] as String?,
);

Map<String, dynamic> _$FoodLogToJson(_FoodLog instance) => <String, dynamic>{
  'id': instance.id,
  'clientId': instance.clientId,
  'logDate': instance.logDate.toIso8601String(),
  'meal': _$MealTypeEnumMap[instance.meal]!,
  'label': instance.label,
  'servingLabel': instance.servingLabel,
  'grams': instance.grams,
  'kcal': instance.kcal,
  'proteinG': instance.proteinG,
  'carbsG': instance.carbsG,
  'fatG': instance.fatG,
  'source': instance.source,
  'foodId': instance.foodId,
  'photoPath': instance.photoPath,
};

const _$MealTypeEnumMap = {
  MealType.breakfast: 'breakfast',
  MealType.lunch: 'lunch',
  MealType.snacks: 'snacks',
  MealType.dinner: 'dinner',
};
