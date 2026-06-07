import 'package:supabase_flutter/supabase_flutter.dart';

/// [OPT-002] Returns true if the user is authenticated for routing/navigation purposes.
///
/// Email users are authenticated only if [User.emailConfirmedAt] is set.
/// OAuth users (Google, Apple) are authenticated even without [emailConfirmedAt],
/// because Supabase does not set this field for OAuth providers.
bool isUserAuthenticated(User? user) {
  if (user == null) return false;
  if (user.emailConfirmedAt != null) return true;
  // OAuth providers don't set emailConfirmedAt — check identities
  final identities = user.identities;
  if (identities == null || identities.isEmpty) return false;
  return identities.any((i) => i.provider != 'email');
}

/// [OPT-002] Returns true if the user only has email identities (no OAuth).
///
/// When true, email confirmation is required for the user to be authenticated.
bool isEmailOnlyUser(User user) {
  final identities = user.identities;
  if (identities == null || identities.isEmpty) return true;
  return identities.every((i) => i.provider == 'email');
}
