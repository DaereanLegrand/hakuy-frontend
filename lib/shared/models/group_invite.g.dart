// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_invite.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GroupInvite _$GroupInviteFromJson(Map<String, dynamic> json) => _GroupInvite(
  membershipId: json['id'] as String,
  groupId: json['group_id'] as String,
  role: json['role'] as String? ?? 'member',
  groupName: json['group_name'] as String?,
);

Map<String, dynamic> _$GroupInviteToJson(_GroupInvite instance) =>
    <String, dynamic>{
      'id': instance.membershipId,
      'group_id': instance.groupId,
      'role': instance.role,
      'group_name': instance.groupName,
    };
