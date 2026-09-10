import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/app_role.dart';
import '../../../shared/services/supabase_config.dart';
import '../../auth/providers/auth_provider.dart';

final _log = AppLogger('AlleyCatRoles');

// [ALLC-ROLE] The caller's DB-backed roles (revocation is immediate). Watches
// the auth state so the set re-fetches on sign-in/out; empty when signed out.
final userRolesProvider = FutureProvider.autoDispose<Set<AppRole>>((ref) async {
  final uid = ref.watch(currentUserProvider)?.id;
  if (uid == null) return <AppRole>{};

  try {
    final rows = (await SupabaseConfig.client
        .from(SupabaseSchema.userRoles)
        .select(SupabaseSchema.colRole)
        .eq(SupabaseSchema.colUserId, uid)) as List<dynamic>?;

    final roles = <AppRole>{};
    for (final row in rows ?? []) {
      final map = row is Map<String, dynamic> ? row : null;
      final role = appRoleFromDb(map?[SupabaseSchema.colRole] as String?);
      if (role != null) roles.add(role);
    }
    return roles;
  } catch (e, st) {
    _log.error('userRoles fetch error', e, st);
    throw e.toAppError();
  }
});

// [ALLC-ROLE] UX gate only — every write is re-authorized server-side. False
// while roles are loading or errored (fail closed).
final isAdminProvider = Provider<bool>((ref) {
  final roles = ref.watch(userRolesProvider).value;
  return roles?.contains(AppRole.admin) ?? false;
});
