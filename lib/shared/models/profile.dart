// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

@freezed
abstract class Profile with _$Profile {
  const factory Profile({
    required String id,
    @JsonKey(name: 'display_name') String? displayName,
    @JsonKey(name: 'handle') String? handle,
    @JsonKey(name: 'profile_visibility') @Default('only_me') String profileVisibility,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'activity_type') @Default('bike') String activityType,
    @JsonKey(name: 'nation_id') String? nationId,
    @JsonKey(name: 'team_id') String? teamId,
    @JsonKey(name: 'prisma_shards') @Default(0) int prismaShards,
    @JsonKey(name: 'theme_preference') @Default('auto') String themePreference,
    @JsonKey(name: 'time_obfuscation_minutes') @Default(30) int timeObfuscationMinutes,
    @JsonKey(name: 'default_visibility') @Default('only_me') String defaultVisibility,
    @JsonKey(name: 'onboarding_complete') @Default(false) bool onboardingComplete,
    @JsonKey(name: 'created_at') DateTime? createdAt,
  }) = _Profile;

  factory Profile.fromJson(Map<String, dynamic> json) =>
      _$ProfileFromJson(json);
}
