// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'friend_request.freezed.dart';
part 'friend_request.g.dart';

// [SOC-001]
@freezed
abstract class FriendRequest with _$FriendRequest {
  const factory FriendRequest({
    required String type,
    @JsonKey(name: 'friendship_id') required String friendshipId,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    String? username,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
  }) = _FriendRequest;
  const FriendRequest._();

  factory FriendRequest.fromJson(Map<String, dynamic> json) =>
      _$FriendRequestFromJson(json);

  bool get isReceived => type == 'received';
}
