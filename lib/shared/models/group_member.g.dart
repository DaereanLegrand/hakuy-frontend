// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GroupMemberImpl _$$GroupMemberImplFromJson(Map<String, dynamic> json) =>
    _$GroupMemberImpl(
      id: json['id'] as String,
      groupId: json['group_id'] as String,
      userId: json['user_id'] as String,
      role: $enumDecodeNullable(_$GroupRoleEnumMap, json['role']) ??
          GroupRole.member,
      status: json['status'] as String? ?? 'active',
      joinedAt: DateTime.parse(json['joined_at'] as String),
      username: json['username'] as String?,
      avatarUrl: json['avatar_url'] as String?,
    );

Map<String, dynamic> _$$GroupMemberImplToJson(_$GroupMemberImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'group_id': instance.groupId,
      'user_id': instance.userId,
      'role': _$GroupRoleEnumMap[instance.role]!,
      'status': instance.status,
      'joined_at': instance.joinedAt.toIso8601String(),
      'username': instance.username,
      'avatar_url': instance.avatarUrl,
    };

const _$GroupRoleEnumMap = {
  GroupRole.member: 'member',
  GroupRole.group_admin: 'group_admin',
  GroupRole.co_admin: 'co_admin',
};
