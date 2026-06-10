// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_invite.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GroupInviteImpl _$$GroupInviteImplFromJson(Map<String, dynamic> json) =>
    _$GroupInviteImpl(
      membershipId: json['id'] as String,
      groupId: json['group_id'] as String,
      role: json['role'] as String? ?? 'member',
      groupName: json['group_name'] as String?,
    );

Map<String, dynamic> _$$GroupInviteImplToJson(_$GroupInviteImpl instance) =>
    <String, dynamic>{
      'id': instance.membershipId,
      'group_id': instance.groupId,
      'role': instance.role,
      'group_name': instance.groupName,
    };
