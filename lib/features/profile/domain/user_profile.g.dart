// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
  displayName: json['displayName'] as String,
  kcalTarget: (json['kcalTarget'] as num).toInt(),
  proteinG: (json['proteinG'] as num).toInt(),
  carbsG: (json['carbsG'] as num).toInt(),
  fatG: (json['fatG'] as num).toInt(),
  shareMode: json['shareMode'] as String,
  weightKg: (json['weightKg'] as num).toDouble(),
  heightCm: (json['heightCm'] as num).toInt(),
  goal: json['goal'] as String,
  unitSystem: json['unitSystem'] as String? ?? 'metric',
  bmr: (json['bmr'] as num?)?.toDouble(),
);

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'displayName': instance.displayName,
      'kcalTarget': instance.kcalTarget,
      'proteinG': instance.proteinG,
      'carbsG': instance.carbsG,
      'fatG': instance.fatG,
      'shareMode': instance.shareMode,
      'weightKg': instance.weightKg,
      'heightCm': instance.heightCm,
      'goal': instance.goal,
      'unitSystem': instance.unitSystem,
      'bmr': instance.bmr,
    };
