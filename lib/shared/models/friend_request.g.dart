// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FriendRequestImpl _$$FriendRequestImplFromJson(Map<String, dynamic> json) =>
    _$FriendRequestImpl(
      type: json['type'] as String,
      friendshipId: json['friendship_id'] as String,
      userId: json['user_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      username: json['username'] as String?,
      avatarUrl: json['avatar_url'] as String?,
    );

Map<String, dynamic> _$$FriendRequestImplToJson(_$FriendRequestImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'friendship_id': instance.friendshipId,
      'user_id': instance.userId,
      'created_at': instance.createdAt.toIso8601String(),
      'username': instance.username,
      'avatar_url': instance.avatarUrl,
    };
