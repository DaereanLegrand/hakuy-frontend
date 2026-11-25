// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feed_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FeedItem _$FeedItemFromJson(Map<String, dynamic> json) => _FeedItem(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  displayName: json['display_name'] as String?,
  handle: json['handle'] as String?,
  avatarUrl: json['avatar_url'] as String?,
  type: json['type'] as String? ?? 'ride_complete',
  payload: json['payload'] == null
      ? const {}
      : parseFeedPayload(json['payload']),
  visibility: json['visibility'] as String? ?? 'public',
  isPublic: json['is_public'] as bool? ?? true,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$FeedItemToJson(_FeedItem instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'display_name': instance.displayName,
  'handle': instance.handle,
  'avatar_url': instance.avatarUrl,
  'type': instance.type,
  'payload': instance.payload,
  'visibility': instance.visibility,
  'is_public': instance.isPublic,
  'created_at': instance.createdAt.toIso8601String(),
};
