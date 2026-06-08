import 'package:uuid/uuid.dart';

import '../../../core/utils/app_logger.dart';
import '../../../shared/models/friend.dart';
import '../../../shared/models/friend_request.dart';
import '../../../shared/models/friendship.dart';
import '../../../shared/models/group_invite.dart';
import '../../../shared/models/group_member.dart';
import '../../../shared/models/profile.dart';
import '../../../shared/models/user_search_result.dart';
import '../../../shared/models/vgroup.dart';
import '../../../shared/services/supabase_config.dart';

class SocialService {
  static final _log = AppLogger('SocialService');
  static const _uuid = Uuid();

  String get uid => SupabaseConfig.currentUser!.id;

  FriendshipStatus? _parseStatus(String? s) {
    switch (s) {
      case 'accepted': return FriendshipStatus.accepted;
      case 'blocked': return FriendshipStatus.blocked;
      case 'pending': return FriendshipStatus.pending;
      default: return null;
    }
  }

  Future<FriendshipStatus?> getFriendshipStatus(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from('friendships')
          .select('status')
          .or('requester_id.eq.$uid,addressee_id.eq.$uid')
          .or('requester_id.eq.$userId,addressee_id.eq.$userId');
      final rows = res as List<dynamic>? ?? [];
      if (rows.isEmpty) return null;
      final bothMatch = rows.where((r) {
        final m = r as Map<String, dynamic>;
        return (m['requester_id'] == uid && m['addressee_id'] == userId) ||
            (m['requester_id'] == userId && m['addressee_id'] == uid);
      });
      if (bothMatch.isEmpty) return null;
      final status = bothMatch.first['status'] as String?;
      return _parseStatus(status);
    } catch (e) {
      return null;
    }
  }

  Future<Friendship?> getFriendshipDetail(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from('friendships')
          .select()
          .or('requester_id.eq.$uid,addressee_id.eq.$uid')
          .or('requester_id.eq.$userId,addressee_id.eq.$userId')
          .limit(1)
          .single();
      return Friendship.fromJson(res);
    } catch (_) {
      return null;
    }
  }

  Future<String?> getFriendshipIdForUser(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from('friendships')
          .select('id')
          .or('requester_id.eq.$uid,addressee_id.eq.$uid')
          .or('requester_id.eq.$userId,addressee_id.eq.$userId')
          .limit(1)
          .maybeSingle();
      final row = res;
      return row?['id'] as String?;
    } catch (_) {
      return null;
    }
  }

  // [OPT-013] 1 query (no N+1) — view returns friendship_status + friendship_requester_id
  Future<List<UserSearchResult>> searchUsers(String query) async {
    try {
      final res = await SupabaseConfig.client
          .from('user_search_view')
          .select('id, username, avatar_url, friendship_status, friendship_requester_id')
          .ilike('username', '$query%')
          .neq('id', uid)
          .limit(50);
      final rows = res as List<dynamic>? ?? [];
      return rows
          .map((r) {
            final u = UserSearchResult.fromJson(r as Map<String, dynamic>);
            return u.copyWith(
              avatarUrl: SupabaseConfig.normalizeStorageUrl(u.avatarUrl),
            );
          })
          // [OPT-013] Filter sent-blocks in memory (no extra DB call)
          .where((u) => !_isSentBlock(u))
          .toList();
    } catch (e) {
      _log.error('searchUsers error: $e');
      return [];
    }
  }

  // [OPT-013] Skip users where current user is the blocker (sent block)
  bool _isSentBlock(UserSearchResult u) =>
      u.friendshipStatus == FriendshipStatus.blocked &&
      u.friendshipRequesterId == uid;

  Future<void> sendFriendRequest(String userId) async {
    final existingId = await getFriendshipIdForUser(userId);
    if (existingId != null) return;
    await SupabaseConfig.client.from('friendships').insert({
      'requester_id': uid,
      'addressee_id': userId,
      'status': 'pending',
    });
  }

  Future<void> acceptFriendRequest(String friendshipId) async {
    await SupabaseConfig.client
        .from('friendships')
        .update({'status': 'accepted'})
        .eq('id', friendshipId);
  }

  Future<void> declineFriendRequest(String friendshipId) async {
    await SupabaseConfig.client.from('friendships').delete().eq('id', friendshipId);
  }

  Future<void> blockUser(String userId) async {
    final existingId = await getFriendshipIdForUser(userId);
    if (existingId != null) {
      await SupabaseConfig.client.from('friendships').delete().eq('id', existingId);
    }
    await SupabaseConfig.client.from('friendships').insert({
      'requester_id': uid,
      'addressee_id': userId,
      'status': 'blocked',
    });
  }

  Future<void> unblockUser(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from('friendships')
          .select('id')
          .or('requester_id.eq.$uid,addressee_id.eq.$uid')
          .or('requester_id.eq.$userId,addressee_id.eq.$userId')
          .eq('status', 'blocked')
          .maybeSingle();
      final row = res;
      if (row != null) {
        await SupabaseConfig.client.from('friendships').delete().eq('id', row['id'] as String);
      }
    } catch (_) {}
  }

  Future<bool> getBlockStatus(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from('friendships')
          .select('id')
          .or('requester_id.eq.$uid,addressee_id.eq.$uid')
          .or('requester_id.eq.$userId,addressee_id.eq.$userId')
          .eq('status', 'blocked')
          .maybeSingle();
      return res != null;
    } catch (_) {
      return false;
    }
  }

  Future<List<Friend>> getFriends() async {
    try {
      final res = await SupabaseConfig.client
          .from('friendships')
          .select('id, requester_id, addressee_id')
          .or('requester_id.eq.$uid,addressee_id.eq.$uid')
          .eq('status', 'accepted');
      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) {
        final m = r as Map<String, dynamic>;
        final otherId = m['requester_id'] == uid
            ? m['addressee_id'] as String
            : m['requester_id'] as String;
        return Friend(
          friendshipId: m['id'] as String,
          userId: otherId,
        );
      }).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> removeFriend(String friendshipId) async {
    await SupabaseConfig.client.from('friendships').delete().eq('id', friendshipId);
  }

  Future<List<FriendRequest>> getFriendRequests() async {
    try {
      final received = await SupabaseConfig.client
          .from('friendships')
          .select('id, requester_id, created_at, profiles!friendships_requester_id_fkey(display_name, avatar_url)')
          .eq('addressee_id', uid)
          .eq('status', 'pending');
      final sent = await SupabaseConfig.client
          .from('friendships')
          .select('id, addressee_id, created_at, profiles!friendships_addressee_id_fkey(display_name, avatar_url)')
          .eq('requester_id', uid)
          .eq('status', 'pending');

      final result = <FriendRequest>[];
      for (final r in (received as List<dynamic>? ?? [])) {
        final m = r as Map<String, dynamic>;
        final profile = m['profiles'] as Map<String, dynamic>?;
        result.add(FriendRequest(
          type: 'received',
          friendshipId: m['id'] as String,
          userId: m['requester_id'] as String,
          createdAt: DateTime.parse(m['created_at'] as String),
          username: profile?['display_name'] as String?,
          avatarUrl: SupabaseConfig.normalizeStorageUrl(profile?['avatar_url'] as String?),
        ));
      }
      for (final r in (sent as List<dynamic>? ?? [])) {
        final m = r as Map<String, dynamic>;
        final profile = m['profiles'] as Map<String, dynamic>?;
        result.add(FriendRequest(
          type: 'sent',
          friendshipId: m['id'] as String,
          userId: m['addressee_id'] as String,
          createdAt: DateTime.parse(m['created_at'] as String),
          username: profile?['display_name'] as String?,
          avatarUrl: SupabaseConfig.normalizeStorageUrl(profile?['avatar_url'] as String?),
        ));
      }
      return result;
    } catch (e) {
      _log.error('getFriendRequests error: $e');
      return [];
    }
  }

  Future<List<UserSearchResult>> getBlockedUsers() async {
    try {
      final res = await SupabaseConfig.client
          .from('friendships')
          .select('addressee_id')
          .eq('requester_id', uid)
          .eq('status', 'blocked');
      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) => UserSearchResult(id: (r as Map)['addressee_id'] as String, username: '')).toList();
    } catch (_) {
      return [];
    }
  }

  Future<VGroup> createGroup({
    required String name,
    String? description,
    String? coverUrl,
  }) async {
    final groupId = await SupabaseConfig.client.rpc(
      'create_group_atomic',
      params: {
        'p_name': name,
        'p_description': description,
        'p_cover_url': coverUrl,
      },
    ) as String;
    return VGroup(
      id: groupId,
      name: name,
      description: description,
      coverUrl: coverUrl,
      createdByUserId: uid,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      myRole: 'group_admin',
    );
  }

  Future<VGroup?> getGroup(String groupId) async {
    try {
      final res = await SupabaseConfig.client
          .from('groups')
          .select('*, group_members!inner(role)')
          .eq('id', groupId)
          .eq('group_members.user_id', uid)
          .single();
      final m = res;
      final members = m['group_members'] as List<dynamic>? ?? [];
      final role = members.isNotEmpty ? (members.first as Map)['role'] as String? : null;
      final clean = Map<String, dynamic>.from(m);
      if (role != null) clean['my_role'] = role;
      return VGroup.fromJson(clean);
    } catch (_) {
      return null;
    }
  }

  Future<void> updateGroup(String groupId, Map<String, dynamic> patch) async {
    await SupabaseConfig.client.from('groups').update(patch).eq('id', groupId);
  }

  Future<List<VGroup>> getMyGroups() async {
    try {
      final res = await SupabaseConfig.client
          .from('groups')
          .select('*, group_members!inner(role)')
          .eq('group_members.user_id', uid)
          .eq('group_members.status', 'active');
      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) {
        final m = r as Map<String, dynamic>;
        final gm = (m['group_members'] as List<dynamic>?)?.first;
        final role = gm != null ? (gm as Map)['role'] as String? : null;
        final clean = Map<String, dynamic>.from(m);
        if (role != null) clean['my_role'] = role;
        return VGroup.fromJson(clean);
      }).toList();
    } catch (e) {
      _log.error('getMyGroups error: $e');
      return [];
    }
  }

  Future<List<GroupMember>> getGroupMembers(String groupId) async {
    try {
      final res = await SupabaseConfig.client.rpc(
        'get_group_members',
        params: {'p_group_id': groupId},
      ) as List<dynamic>? ?? [];
      return (res as List<dynamic>? ?? []).map((r) {
        final m = r as Map<String, dynamic>;
        final profile = m['profiles'] as Map<String, dynamic>?;
        final clean = Map<String, dynamic>.from(m);
        if (profile != null) {
          clean['username'] ??= profile['display_name'];
          clean['avatar_url'] ??= profile['avatar_url'];
        }
        return GroupMember.fromJson(clean);
      }).toList();
    } catch (e) {
      _log.error('getGroupMembers error: $e');
      return [];
    }
  }

  Future<int> getUserGroupCount() async {
    try {
      final res = await SupabaseConfig.client
          .from('group_members')
          .select('id')
          .eq('user_id', uid)
          .eq('role', 'group_admin');
      return (res as List<dynamic>?)?.length ?? 0;
    } catch (_) {
      return 0;
    }
  }

  Future<List<GroupInvite>> getGroupInvites() async {
    try {
      final res = await SupabaseConfig.client
          .from('group_members')
          .select('id, group_id, role, groups(name)')
          .eq('user_id', uid)
          .eq('status', 'invited');
      final rows = res as List<dynamic>? ?? [];
      _log.info('getGroupInvites raw: $rows');
      return rows.map((r) {
        final m = r as Map<String, dynamic>;
        final group = m['groups'] as Map<String, dynamic>?;
        final clean = Map<String, dynamic>.from(m);
        clean['group_name'] = group?['name'] as String? ?? '';
        return GroupInvite.fromJson(clean);
      }).toList();
    } catch (e) {
      _log.error('getGroupInvites error: $e');
      return [];
    }
  }

  Future<void> acceptGroupInvite(String membershipId) async {
    await SupabaseConfig.client
        .from('group_members')
        .update({'status': 'active'})
        .eq('id', membershipId);
  }

  Future<void> declineGroupInvite(String membershipId) async {
    await SupabaseConfig.client.from('group_members').delete().eq('id', membershipId);
  }

  Future<void> joinGroup(String groupId) async {
    await SupabaseConfig.client.from('group_members').insert({
      'group_id': groupId,
      'user_id': uid,
      'role': 'member',
    });
  }

  Future<void> leaveGroup(String groupId) async {
    await SupabaseConfig.client.rpc(
      'leave_group',
      params: {'p_group_id': groupId},
    );
  }

  Future<void> inviteMember(String groupId, String userId) async {
    await SupabaseConfig.client.rpc(
      'invite_member',
      params: {'p_group_id': groupId, 'p_user_id': userId},
    );
  }

  Future<void> kickMember(String groupId, String userId) async {
    await SupabaseConfig.client.rpc(
      'kick_member',
      params: {'p_group_id': groupId, 'p_user_id': userId},
    );
  }

  Future<void> transferAdmin(String groupId, String newAdminId) async {
    await SupabaseConfig.client.rpc(
      'transfer_admin',
      params: {'p_group_id': groupId, 'p_new_admin_id': newAdminId},
    );
  }

  Future<void> setMemberRole(String groupId, String userId, String role) async {
    await SupabaseConfig.client.rpc(
      'set_member_role',
      params: {'p_group_id': groupId, 'p_user_id': userId, 'p_role': role},
    );
  }

  Future<Profile?> getUserProfile(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from('profiles')
          .select('id, display_name, avatar_url')
          .eq('id', userId)
          .single();
      final m = res as Map<String, dynamic>?;
      if (m == null) return null;
      final clean = Map<String, dynamic>.from(m);
      clean['displayName'] = clean.remove('display_name');
      clean['avatarUrl'] = clean.remove('avatar_url');
      if (clean['avatarUrl'] != null) {
        clean['avatarUrl'] = SupabaseConfig.normalizeStorageUrl(clean['avatarUrl'] as String?);
      }
      return Profile.fromJson(clean);
    } catch (_) {
      return null;
    }
  }
}
