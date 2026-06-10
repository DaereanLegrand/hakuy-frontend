// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'friendship.dart';

part 'user_search_result.freezed.dart';
part 'user_search_result.g.dart';

// [SOC-001]
@freezed
class UserSearchResult with _$UserSearchResult {
  const factory UserSearchResult({
    required String id,
    required String username,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'friendship_status') FriendshipStatus? friendshipStatus,
    @JsonKey(name: 'friendship_requester_id') String? friendshipRequesterId, // [OPT-013]
  }) = _UserSearchResult;

  factory UserSearchResult.fromJson(Map<String, dynamic> json) =>
      _$UserSearchResultFromJson(json);
}
