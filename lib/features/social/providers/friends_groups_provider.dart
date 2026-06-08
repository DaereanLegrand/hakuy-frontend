import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/app_logger.dart';
import '../../../shared/models/friend.dart';
import '../../../shared/models/friend_request.dart';
import '../../../shared/models/group_invite.dart';
import '../../../shared/models/user_search_result.dart';
import '../../../shared/models/vgroup.dart';
import '../services/social_service.dart';

// [SOC-PRV-001] FriendsGroupsState — plain data, no loading/error
class FriendsGroupsState {
  final List<Friend> friends;
  final List<FriendRequest> friendRequests;
  final List<GroupInvite> groupInvites;
  final List<VGroup> myGroups;
  final List<UserSearchResult> blockedUsers;

  const FriendsGroupsState({
    this.friends = const [],
    this.friendRequests = const [],
    this.groupInvites = const [],
    this.myGroups = const [],
    this.blockedUsers = const [],
  });

  FriendsGroupsState copyWith({
    List<Friend>? friends,
    List<FriendRequest>? friendRequests,
    List<GroupInvite>? groupInvites,
    List<VGroup>? myGroups,
    List<UserSearchResult>? blockedUsers,
  }) =>
      FriendsGroupsState(
        friends: friends ?? this.friends,
        friendRequests: friendRequests ?? this.friendRequests,
        groupInvites: groupInvites ?? this.groupInvites,
        myGroups: myGroups ?? this.myGroups,
        blockedUsers: blockedUsers ?? this.blockedUsers,
      );
}

// [SOC-PRV-002] FriendsGroupsNotifier
class FriendsGroupsNotifier extends AsyncNotifier<FriendsGroupsState> {
  final _log = AppLogger('FriendsGroups');
  final SocialService _service = SocialService();

  @override
  Future<FriendsGroupsState> build() async {
    final results = await Future.wait([
      _service.getFriends(),
      _service.getFriendRequests(),
      _service.getGroupInvites(),
      _service.getMyGroups(),
      _service.getBlockedUsers(),
    ]);
    return FriendsGroupsState(
      friends: results[0] as List<Friend>,
      friendRequests: results[1] as List<FriendRequest>,
      groupInvites: results[2] as List<GroupInvite>,
      myGroups: results[3] as List<VGroup>,
      blockedUsers: results[4] as List<UserSearchResult>,
    );
  }

  Future<void> refreshAll() async {
    ref.invalidateSelf();
  }

  Future<void> sendFriendRequest(String userId) async {
    await _service.sendFriendRequest(userId);
    ref.invalidateSelf();
  }

  Future<void> acceptFriendRequest(String friendshipId) async {
    await _service.acceptFriendRequest(friendshipId);
    ref.invalidateSelf();
  }

  Future<void> declineFriendRequest(String friendshipId) async {
    await _service.declineFriendRequest(friendshipId);
    ref.invalidateSelf();
  }

  Future<void> cancelFriendRequest(String friendshipId) async {
    await _service.declineFriendRequest(friendshipId);
    ref.invalidateSelf();
  }

  Future<void> removeFriend(String friendshipId) async {
    await _service.removeFriend(friendshipId);
    ref.invalidateSelf();
  }

  Future<void> blockUser(String userId) async {
    await _service.blockUser(userId);
    ref.invalidateSelf();
  }

  Future<void> unblockUser(String userId) async {
    await _service.unblockUser(userId);
    ref.invalidateSelf();
  }

  Future<VGroup> createGroup(String name, String? description) async {
    final group = await _service.createGroup(name: name, description: description);
    ref.invalidateSelf();
    return group;
  }

  Future<void> leaveGroup(String groupId) async {
    await _service.leaveGroup(groupId);
    ref.invalidateSelf();
  }

  Future<void> acceptGroupInvite(String membershipId) async {
    await _service.acceptGroupInvite(membershipId);
    ref.invalidateSelf();
  }

  Future<void> declineGroupInvite(String membershipId) async {
    await _service.declineGroupInvite(membershipId);
    ref.invalidateSelf();
  }

  Future<void> kickMember(String groupId, String userId) async {
    await _service.kickMember(groupId, userId);
    ref.invalidateSelf();
  }

  Future<void> transferAdmin(String groupId, String newAdminId) async {
    await _service.transferAdmin(groupId, newAdminId);
    ref.invalidateSelf();
  }
}

// [SOC-PRV-003]
final friendsGroupsProvider = AsyncNotifierProvider<FriendsGroupsNotifier, FriendsGroupsState>(
  FriendsGroupsNotifier.new,
);
