// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crew_snapshot.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CrewMember _$CrewMemberFromJson(Map<String, dynamic> json) => _CrewMember(
  id: json['id'] as String,
  name: json['name'] as String,
  initials: json['initials'] as String,
  rank: (json['rank'] as num).toInt(),
  score: (json['score'] as num).toInt(),
  detail: json['detail'] as String,
  needsNudge: json['needsNudge'] as bool,
  isYou: json['isYou'] as bool,
);

Map<String, dynamic> _$CrewMemberToJson(_CrewMember instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'initials': instance.initials,
      'rank': instance.rank,
      'score': instance.score,
      'detail': instance.detail,
      'needsNudge': instance.needsNudge,
      'isYou': instance.isYou,
    };

_CrewActivity _$CrewActivityFromJson(Map<String, dynamic> json) =>
    _CrewActivity(
      id: json['id'] as String,
      text: json['text'] as String,
      timeLabel: json['timeLabel'] as String,
      tone: json['tone'] as String,
    );

Map<String, dynamic> _$CrewActivityToJson(_CrewActivity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'timeLabel': instance.timeLabel,
      'tone': instance.tone,
    };

_CrewSnapshot _$CrewSnapshotFromJson(Map<String, dynamic> json) =>
    _CrewSnapshot(
      name: json['name'] as String,
      inviteCode: json['inviteCode'] as String,
      members: (json['members'] as List<dynamic>)
          .map((e) => CrewMember.fromJson(e as Map<String, dynamic>))
          .toList(),
      activity: (json['activity'] as List<dynamic>)
          .map((e) => CrewActivity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CrewSnapshotToJson(_CrewSnapshot instance) =>
    <String, dynamic>{
      'name': instance.name,
      'inviteCode': instance.inviteCode,
      'members': instance.members,
      'activity': instance.activity,
    };
