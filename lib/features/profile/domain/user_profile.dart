import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
abstract class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String displayName,
    required int kcalTarget,
    required int proteinG,
    required int carbsG,
    required int fatG,
    required String shareMode,
    required double weightKg,
    required int heightCm,
    required String goal,
    @Default('metric') String unitSystem,

    /// Null until onboarding stores sex and birth year.
    double? bmr,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, Object?> json) =>
      _$UserProfileFromJson(json);
}
