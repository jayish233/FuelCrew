import 'package:freezed_annotation/freezed_annotation.dart';

part 'crew_snapshot.freezed.dart';
part 'crew_snapshot.g.dart';

@freezed
abstract class CrewMember with _$CrewMember {
  const factory CrewMember({
    required String id,
    required String name,
    required String initials,
    required int rank,

    required int score,
    required String detail,
    required bool needsNudge,
    required bool isYou,
  }) = _CrewMember;

  factory CrewMember.fromJson(Map<String, Object?> json) =>
      _$CrewMemberFromJson(json);
}

@freezed
abstract class CrewActivity with _$CrewActivity {
  const factory CrewActivity({
    required String id,
    required String text,
    required String timeLabel,
    required String tone,
  }) = _CrewActivity;

  factory CrewActivity.fromJson(Map<String, Object?> json) =>
      _$CrewActivityFromJson(json);
}

@freezed
abstract class CrewSnapshot with _$CrewSnapshot {
  const factory CrewSnapshot({
    required String name,
    required String inviteCode,
    required List<CrewMember> members,
    required List<CrewActivity> activity,
  }) = _CrewSnapshot;

  factory CrewSnapshot.fromJson(Map<String, Object?> json) =>
      _$CrewSnapshotFromJson(json);
}
