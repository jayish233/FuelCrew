// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scan_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScanItem _$ScanItemFromJson(Map<String, dynamic> json) => _ScanItem(
  id: json['id'] as String,
  name: json['name'] as String,
  grams: (json['grams'] as num).toDouble(),
  kcalPer100g: (json['kcalPer100g'] as num).toDouble(),
  proteinPer100g: (json['proteinPer100g'] as num).toDouble(),
  carbsPer100g: (json['carbsPer100g'] as num).toDouble(),
  fatPer100g: (json['fatPer100g'] as num).toDouble(),
  confidence: $enumDecode(_$ScanConfidenceEnumMap, json['confidence']),
  foodId: json['foodId'] as String?,
);

Map<String, dynamic> _$ScanItemToJson(_ScanItem instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'grams': instance.grams,
  'kcalPer100g': instance.kcalPer100g,
  'proteinPer100g': instance.proteinPer100g,
  'carbsPer100g': instance.carbsPer100g,
  'fatPer100g': instance.fatPer100g,
  'confidence': _$ScanConfidenceEnumMap[instance.confidence]!,
  'foodId': instance.foodId,
};

const _$ScanConfidenceEnumMap = {
  ScanConfidence.high: 'high',
  ScanConfidence.checkPortion: 'checkPortion',
};
