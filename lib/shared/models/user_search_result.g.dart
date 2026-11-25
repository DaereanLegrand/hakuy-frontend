// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_search_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserSearchResult _$UserSearchResultFromJson(Map<String, dynamic> json) =>
    _UserSearchResult(
      id: json['id'] as String,
      username: json['username'] as String?,
      handle: json['handle'] as String?,
      profileVisibility: json['profile_visibility'] as String? ?? 'public',
      avatarUrl: json['avatar_url'] as String?,
      friendshipStatus: $enumDecodeNullable(
        _$FriendshipStatusEnumMap,
        json['friendship_status'],
      ),
      friendshipRequesterId: json['friendship_requester_id'] as String?,
    );

Map<String, dynamic> _$UserSearchResultToJson(_UserSearchResult instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'handle': instance.handle,
      'profile_visibility': instance.profileVisibility,
      'avatar_url': instance.avatarUrl,
      'friendship_status': _$FriendshipStatusEnumMap[instance.friendshipStatus],
      'friendship_requester_id': instance.friendshipRequesterId,
    };

const _$FriendshipStatusEnumMap = {
  FriendshipStatus.pending: 'pending',
  FriendshipStatus.accepted: 'accepted',
  FriendshipStatus.blocked: 'blocked',
};
