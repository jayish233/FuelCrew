// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServingOption _$ServingOptionFromJson(Map<String, dynamic> json) =>
    _ServingOption(
      label: json['label'] as String,
      grams: (json['grams'] as num).toDouble(),
    );

Map<String, dynamic> _$ServingOptionToJson(_ServingOption instance) =>
    <String, dynamic>{'label': instance.label, 'grams': instance.grams};

_FoodItem _$FoodItemFromJson(Map<String, dynamic> json) => _FoodItem(
  id: json['id'] as String,
  name: json['name'] as String,
  kcalPer100g: (json['kcalPer100g'] as num).toDouble(),
  proteinPer100g: (json['proteinPer100g'] as num).toDouble(),
  carbsPer100g: (json['carbsPer100g'] as num).toDouble(),
  fatPer100g: (json['fatPer100g'] as num).toDouble(),
  brand: json['brand'] as String?,
  subtitle: json['subtitle'] as String?,
  servings:
      (json['servings'] as List<dynamic>?)
          ?.map((e) => ServingOption.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ServingOption>[],
  recent: json['recent'] as bool? ?? false,
  favorite: json['favorite'] as bool? ?? false,
  source: json['source'] as String? ?? 'seed',
  barcode: json['barcode'] as String?,
  mine: json['mine'] as bool? ?? false,
);

Map<String, dynamic> _$FoodItemToJson(_FoodItem instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'kcalPer100g': instance.kcalPer100g,
  'proteinPer100g': instance.proteinPer100g,
  'carbsPer100g': instance.carbsPer100g,
  'fatPer100g': instance.fatPer100g,
  'brand': instance.brand,
  'subtitle': instance.subtitle,
  'servings': instance.servings,
  'recent': instance.recent,
  'favorite': instance.favorite,
  'source': instance.source,
  'barcode': instance.barcode,
  'mine': instance.mine,
};
