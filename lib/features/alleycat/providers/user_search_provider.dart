import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/models/user_search_result.dart';
import '../../social/services/social_service.dart';

// [ALLC-ROLE] Thin controller over SocialService.searchUsers — the caller owns
// the debounce. Trimmed-empty queries short-circuit without a network call.
class UserSearchController {
  UserSearchController(this._service);

  final SocialService _service;

  Future<List<UserSearchResult>> search(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return Future<List<UserSearchResult>>.value(const []);
    }
    return _service.searchUsers(trimmed);
  }
}

final userSearchProvider = Provider<UserSearchController>(
  (ref) => UserSearchController(SocialService()),
);
