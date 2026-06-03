import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/app_logger.dart';
import '../models/social_models.dart';
import '../services/social_service.dart';

// [SOC-PRV-001] FriendsGroupsState
class FriendsGroupsState {
  final List<Map<String, dynamic>> friends;
  final List<FriendRequest> friendRequests;
  final List<GroupInvite> groupInvites;
  final List<VGroup> myGroups;
  final List<Map<String, dynamic>> blockedUsers;
  final bool loading;
  final String? error;
  final bool initialized;

  const FriendsGroupsState({
    this.friends = const [],
    this.friendRequests = const [],
    this.groupInvites = const [],
    this.myGroups = const [],
    this.blockedUsers = const [],
    this.loading = false,
    this.error,
    this.initialized = false,
  });

  FriendsGroupsState copyWith({
    List<Map<String, dynamic>>? friends,
    List<FriendRequest>? friendRequests,
    List<GroupInvite>? groupInvites,
    List<VGroup>? myGroups,
    List<Map<String, dynamic>>? blockedUsers,
    bool? loading,
    String? error,
    bool? initialized,
  }) =>
      FriendsGroupsState(
        friends: friends ?? this.friends,
        friendRequests: friendRequests ?? this.friendRequests,
        groupInvites: groupInvites ?? this.groupInvites,
        myGroups: myGroups ?? this.myGroups,
        blockedUsers: blockedUsers ?? this.blockedUsers,
        loading: loading ?? this.loading,
        error: error,
        initialized: initialized ?? this.initialized,
      );
}

// [SOC-PRV-002] FriendsGroupsNotifier
class FriendsGroupsNotifier extends StateNotifier<FriendsGroupsState> {
  final _log = AppLogger('FriendsGroups');
  final SocialService _service = SocialService();

  FriendsGroupsNotifier() : super(const FriendsGroupsState());

  Future<void> init() async {
    if (state.initialized) return;
    state = state.copyWith(loading: true);
    await Future.wait([
      _fetchFriends(),
      _fetchRequests(),
      _fetchMyGroups(),
    ]);
    state = state.copyWith(loading: false, initialized: true);
  }

  Future<void> refreshAll() async {
    state = state.copyWith(loading: true);
    await Future.wait([
      _fetchFriends(),
      _fetchRequests(),
      _fetchMyGroups(),
      _fetchBlockedUsers(),
    ]);
    state = state.copyWith(loading: false);
  }

  Future<void> _fetchFriends() async {
    final friends = await _service.getFriends();
    state = state.copyWith(friends: friends);
  }

  Future<void> _fetchRequests() async {
    final requests = await _service.getFriendRequests();
    final invites = await _service.getGroupInvites();
    state = state.copyWith(friendRequests: requests, groupInvites: invites);
  }

  Future<void> _fetchMyGroups() async {
    final groups = await _service.getMyGroups();
    state = state.copyWith(myGroups: groups);
  }

  Future<void> _fetchBlockedUsers() async {
    final blocked = await _service.getBlockedUsers();
    state = state.copyWith(blockedUsers: blocked);
  }

  Future<void> sendFriendRequest(String userId) async {
    await _service.sendFriendRequest(userId);
    await _fetchRequests();
  }

  Future<void> acceptFriendRequest(String friendshipId) async {
    await _service.acceptFriendRequest(friendshipId);
    await _fetchFriends();
    await _fetchRequests();
  }

  Future<void> declineFriendRequest(String friendshipId) async {
    await _service.declineFriendRequest(friendshipId);
    await _fetchRequests();
  }

  Future<void> cancelFriendRequest(String friendshipId) async {
    await _service.declineFriendRequest(friendshipId);
    await _fetchRequests();
  }

  Future<void> removeFriend(String friendshipId) async {
    await _service.removeFriend(friendshipId);
    await _fetchFriends();
    await _fetchRequests();
  }

  Future<void> blockUser(String userId) async {
    await _service.blockUser(userId);
    await _fetchFriends();
    await _fetchRequests();
    await _fetchBlockedUsers();
  }

  Future<void> unblockUser(String userId) async {
    await _service.unblockUser(userId);
    await _fetchBlockedUsers();
    await _fetchRequests();
  }

  Future<VGroup> createGroup(String name, String? description) async {
    final group = await _service.createGroup(name: name, description: description);
    await _fetchMyGroups();
    return group;
  }

  Future<void> leaveGroup(String groupId) async {
    await _service.leaveGroup(groupId);
    await _fetchMyGroups();
  }

  Future<void> acceptGroupInvite(String membershipId) async {
    await _service.acceptGroupInvite(membershipId);
    await _fetchRequests();
    await _fetchMyGroups();
  }

  Future<void> declineGroupInvite(String membershipId) async {
    await _service.declineGroupInvite(membershipId);
    await _fetchRequests();
  }

  Future<void> kickMember(String groupId, String userId) async {
    await _service.kickMember(groupId, userId);
  }

  Future<void> transferAdmin(String groupId, String newAdminId) async {
    await _service.transferAdmin(groupId, newAdminId);
  }
}

// [SOC-PRV-003]
final friendsGroupsProvider =
    StateNotifierProvider<FriendsGroupsNotifier, FriendsGroupsState>(
  (ref) => FriendsGroupsNotifier(),
);
