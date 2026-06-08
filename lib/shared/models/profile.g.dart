// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProfileImpl _$$ProfileImplFromJson(Map<String, dynamic> json) =>
    _$ProfileImpl(
      id: json['id'] as String,
      displayName: json['displayName'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      activityType: json['activityType'] as String? ?? 'bike',
      nationId: json['nationId'] as String?,
      teamId: json['teamId'] as String?,
      prismaShards: (json['prismaShards'] as num?)?.toInt() ?? 0,
      themePreference: json['themePreference'] as String? ?? 'auto',
      timeObfuscationMinutes:
          (json['timeObfuscationMinutes'] as num?)?.toInt() ?? 30,
      isPublicByDefault: json['isPublicByDefault'] as bool? ?? false,
      onboardingComplete: json['onboardingComplete'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$ProfileImplToJson(_$ProfileImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'displayName': instance.displayName,
      'avatarUrl': instance.avatarUrl,
      'activityType': instance.activityType,
      'nationId': instance.nationId,
      'teamId': instance.teamId,
      'prismaShards': instance.prismaShards,
      'themePreference': instance.themePreference,
      'timeObfuscationMinutes': instance.timeObfuscationMinutes,
      'isPublicByDefault': instance.isPublicByDefault,
      'onboardingComplete': instance.onboardingComplete,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
