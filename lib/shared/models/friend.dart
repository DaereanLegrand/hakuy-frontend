// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'friendship.dart';

part 'friend.freezed.dart';
part 'friend.g.dart';

// [SOC-001]
@freezed
abstract class Friend with _$Friend {
  const factory Friend({
    @JsonKey(name: 'friendship_id') required String friendshipId,
    @JsonKey(name: 'user_id') required String userId,
    String? username,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @Default(FriendshipStatus.accepted) FriendshipStatus status,
  }) = _Friend;

  factory Friend.fromJson(Map<String, dynamic> json) =>
      _$FriendFromJson(json);
}
