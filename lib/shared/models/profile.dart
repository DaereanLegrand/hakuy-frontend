import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

@freezed
class Profile with _$Profile {
  const factory Profile({
    required String id,
    String? displayName,
    String? avatarUrl,
    @Default('bike') String activityType,
    String? nationId,
    String? teamId,
    @Default(0) int prismaShards,
    @Default('auto') String themePreference,
    @Default(30) int timeObfuscationMinutes,
    @Default(false) bool isPublicByDefault,
    @Default(false) bool onboardingComplete,
    DateTime? createdAt,
  }) = _Profile;

  factory Profile.fromJson(Map<String, dynamic> json) =>
      _$ProfileFromJson(json);
}
