import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/models/profile.dart';
import '../services/social_service.dart';

// [S-CQ-006] Per-friend profile fetch. autoDispose keeps memory bounded when
// the Friends tab is not visible, and pull-to-refresh invalidates the whole
// family so names/avatars never stay stale after a friend edits their profile
// (replaces the never-invalidated _profileCache in friends_tab.dart).
final friendProfileProvider =
    FutureProvider.autoDispose.family<Profile?, String>((ref, userId) async {
  return SocialService().getUserProfile(userId);
});
