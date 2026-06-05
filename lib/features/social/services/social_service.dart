import 'package:uuid/uuid.dart';

import '../../../core/utils/app_logger.dart';
import '../../../shared/services/supabase_config.dart';
import '../models/social_models.dart';

class SocialService {
  static final _log = AppLogger('SocialService');
  static const _uuid = Uuid();

  String get uid => SupabaseConfig.currentUser!.id;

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
      return Friendship.parseStatus(status);
    } catch (e) {
      return null;
    }
  }

  Future<Map<String, dynamic>?> getFriendshipDetail(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from('friendships')
          .select()
          .or('requester_id.eq.$uid,addressee_id.eq.$uid')
          .or('requester_id.eq.$userId,addressee_id.eq.$userId')
          .limit(1)
          .single();
      return res as Map<String, dynamic>?;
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
      final row = res as Map<String, dynamic>?;
      return row?['id'] as String?;
    } catch (_) {
      return null;
    }
  }

  Future<List<UserSearchResult>> searchUsers(String query) async {
    try {
      final res = await SupabaseConfig.client
          .from('user_search_view')
          .select('id, username, avatar_url')
          .ilike('username', '$query%')
          .neq('id', uid)
          .limit(50);
      final rows = res as List<dynamic>? ?? [];
      final results = <UserSearchResult>[];
      for (final r in rows) {
        final m = r as Map<String, dynamic>;
        final otherId = m['id'] as String;
        final status = await getFriendshipStatus(otherId);
        if (status == FriendshipStatus.blocked) {
          final detail = await getFriendshipDetail(otherId);
          if (detail != null && (detail['requester_id'] as String) == uid) continue;
        }
        results.add(UserSearchResult(
          id: otherId,
          username: m['username'] as String? ?? 'Anónimo',
          avatarUrl: SupabaseConfig.normalizeStorageUrl(m['avatar_url'] as String?),
          friendshipStatus: status,
        ));
      }
      return results;
    } catch (e) {
      _log.error('searchUsers error: $e');
      return [];
    }
  }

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
      final row = res as Map<String, dynamic>?;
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

  Future<List<Map<String, dynamic>>> getFriends() async {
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
        return {
          'friendship_id': m['id'] as String,
          'user_id': otherId,
        };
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

  Future<List<Map<String, dynamic>>> getBlockedUsers() async {
    try {
      final res = await SupabaseConfig.client
          .from('friendships')
          .select('addressee_id')
          .eq('requester_id', uid)
          .eq('status', 'blocked');
      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) => {'blocked_user_id': (r as Map)['addressee_id'] as String}).toList();
    } catch (_) {
      return [];
    }
  }

  Future<VGroup> createGroup({
    required String name,
    String? description,
    String? coverUrl,
  }) async {
    final groupId = _uuid.v4();
    await SupabaseConfig.client.from('groups').insert({
      'id': groupId,
      'name': name,
      'description': description,
      'cover_url': coverUrl,
      'created_by_user_id': uid,
    });
    await SupabaseConfig.client.from('group_members').insert({
      'group_id': groupId,
      'user_id': uid,
      'role': 'group_admin',
    });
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
      final m = res as Map<String, dynamic>;
      final members = m['group_members'] as List<dynamic>? ?? [];
      final role = members.isNotEmpty ? (members.first as Map)['role'] as String? : null;
      return VGroup.fromJson(m, myRole: role);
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
          .eq('group_members.user_id', uid);
      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) {
        final m = r as Map<String, dynamic>;
        final gm = (m['group_members'] as List<dynamic>?)?.first;
        final role = gm != null ? (gm as Map)['role'] as String? : null;
        return VGroup.fromJson(m, myRole: role);
      }).toList();
    } catch (e) {
      _log.error('getMyGroups error: $e');
      return [];
    }
  }

  Future<List<GroupMember>> getGroupMembers(String groupId) async {
    try {
      final res = await SupabaseConfig.client
          .from('group_members')
          .select('*, profiles(display_name, avatar_url)')
          .eq('group_id', groupId)
          .eq('status', 'active')
          .order('role')
          .order('joined_at');
      final rows = res as List<dynamic>? ?? [];
      return rows.map((r) => GroupMember.fromJson(r as Map<String, dynamic>)).toList();
    } catch (_) {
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
      final membersRes = await SupabaseConfig.client
          .from('group_members')
          .select('id, group_id, role')
          .eq('user_id', uid)
          .eq('status', 'invited');
      final members = (membersRes as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
      _log.info('getGroupInvites members: $members');
      if (members.isEmpty) return [];

      final groupIds = members.map((m) => m['group_id'] as String).toSet().toList();
      final groupsRes = await SupabaseConfig.client
          .from('groups')
          .select('id, name')
          .inFilter('id', groupIds);
      final groups = (groupsRes as List<dynamic>? ?? []).cast<Map<String, dynamic>>();
      _log.info('getGroupInvites groups: $groups');
      final nameMap = {for (final g in groups) g['id'] as String: g['name'] as String};

      return members.map((m) => GroupInvite(
        membershipId: m['id'] as String,
        groupId: m['group_id'] as String,
        role: m['role'] as String? ?? 'member',
        groupName: nameMap[m['group_id'] as String] ?? '',
      )).toList();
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
    await SupabaseConfig.client
        .from('group_members')
        .delete()
        .eq('group_id', groupId)
        .eq('user_id', uid);
    final res = await SupabaseConfig.client
        .from('group_members')
        .select('id')
        .eq('group_id', groupId);
    if ((res as List<dynamic>?)?.isEmpty ?? true) {
      await SupabaseConfig.client.from('groups').delete().eq('id', groupId);
    }
  }

  Future<void> inviteMember(String groupId, String userId) async {
    await SupabaseConfig.client.from('group_members').insert({
      'group_id': groupId,
      'user_id': userId,
      'role': 'member',
      'status': 'invited',
    });
  }

  Future<void> kickMember(String groupId, String userId) async {
    await SupabaseConfig.client
        .from('group_members')
        .delete()
        .eq('group_id', groupId)
        .eq('user_id', userId);
  }

  Future<void> transferAdmin(String groupId, String newAdminId) async {
    await SupabaseConfig.client
        .from('group_members')
        .update({'role': 'co_admin'})
        .eq('group_id', groupId)
        .eq('user_id', uid)
        .eq('role', 'group_admin');
    await SupabaseConfig.client
        .from('group_members')
        .update({'role': 'group_admin'})
        .eq('group_id', groupId)
        .eq('user_id', newAdminId);
  }

  Future<void> setMemberRole(String groupId, String userId, String role) async {
    await SupabaseConfig.client
        .from('group_members')
        .update({'role': role})
        .eq('group_id', groupId)
        .eq('user_id', userId);
  }

  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    try {
      final res = await SupabaseConfig.client
          .from('profiles')
          .select('id, display_name, avatar_url')
          .eq('id', userId)
          .single();
      final m = res as Map<String, dynamic>?;
      if (m != null && m['avatar_url'] != null) {
        m['avatar_url'] = SupabaseConfig.normalizeStorageUrl(m['avatar_url'] as String?);
      }
      return m;
    } catch (_) {
      return null;
    }
  }
}
