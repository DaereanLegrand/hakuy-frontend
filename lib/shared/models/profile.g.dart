// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileImpl _$$ProfileImplFromJson(Map<String, dynamic> json) =>
    _$ProfileImpl(
      id: json['id'] as String,
      displayName: json['display_name'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      activityType: json['activity_type'] as String? ?? 'bike',
      nationId: json['nation_id'] as String?,
      teamId: json['team_id'] as String?,
      prismaShards: (json['prisma_shards'] as num?)?.toInt() ?? 0,
      themePreference: json['theme_preference'] as String? ?? 'auto',
      timeObfuscationMinutes:
          (json['time_obfuscation_minutes'] as num?)?.toInt() ?? 30,
      isPublicByDefault:
          json['is_public_by_default'] as String? ?? 'ask_every_time',
      onboardingComplete: json['onboarding_complete'] as bool? ?? false,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$ProfileImplToJson(_$ProfileImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'display_name': instance.displayName,
      'avatar_url': instance.avatarUrl,
      'activity_type': instance.activityType,
      'nation_id': instance.nationId,
      'team_id': instance.teamId,
      'prisma_shards': instance.prismaShards,
      'theme_preference': instance.themePreference,
      'time_obfuscation_minutes': instance.timeObfuscationMinutes,
      'is_public_by_default': instance.isPublicByDefault,
      'onboarding_complete': instance.onboardingComplete,
      'created_at': instance.createdAt?.toIso8601String(),
    };
