// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'friendship.freezed.dart';
part 'friendship.g.dart';

// [SOC-001]
enum FriendshipStatus { pending, accepted, blocked }

@freezed
abstract class Friendship with _$Friendship {
  const factory Friendship({
    required String id,
    @JsonKey(name: 'requester_id') required String requesterId,
    @JsonKey(name: 'addressee_id') required String addresseeId,
    @Default(FriendshipStatus.pending) FriendshipStatus status,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _Friendship;

  factory Friendship.fromJson(Map<String, dynamic> json) =>
      _$FriendshipFromJson(json);
}
