import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/alleycat_event_staff.dart';
import '../../../shared/services/supabase_config.dart';

final _log = AppLogger('AlleyCatStaff');

// [ALLC-ROLE] Staff assigned to an event, sorted by display name. Profiles are
// fetched in a second query (no FK-embed dependency) and merged in memory.
final eventStaffProvider = FutureProvider.autoDispose
    .family<List<AlleyCatEventStaff>, String>((ref, eventId) async {
  try {
    final rows = (await SupabaseConfig.client
        .from(SupabaseSchema.alleycatEventStaff)
        .select()
        .eq(SupabaseSchema.colEventId, eventId)) as List<dynamic>?;

    final staff = <AlleyCatEventStaff>[];
    final userIds = <String>{};
    for (final row in rows ?? []) {
      if (row is! Map<String, dynamic>) continue;
      final entry = AlleyCatEventStaff.fromJson(row);
      staff.add(entry);
      userIds.add(entry.userId);
    }

    if (userIds.isNotEmpty) {
      final profiles = (await SupabaseConfig.client
          .from(SupabaseSchema.profiles)
          .select('${SupabaseSchema.colId}, ${SupabaseSchema.colDisplayName}, '
              '${SupabaseSchema.colAvatarUrl}')
          .inFilter(
              SupabaseSchema.colId, userIds.toList())) as List<dynamic>?;

      final byId = <String, Map<String, dynamic>>{};
      for (final row in profiles ?? []) {
        if (row is! Map<String, dynamic>) continue;
        final id = row[SupabaseSchema.colId] as String?;
        if (id != null) byId[id] = row;
      }

      for (var i = 0; i < staff.length; i++) {
        final profile = byId[staff[i].userId];
        if (profile == null) continue;
        staff[i] = staff[i].copyWith(
          displayName: profile[SupabaseSchema.colDisplayName] as String?,
          avatarUrl: SupabaseConfig.normalizeStorageUrl(
              profile[SupabaseSchema.colAvatarUrl] as String?),
        );
      }
    }

    staff.sort((a, b) => (a.displayName ?? '')
        .toLowerCase()
        .compareTo((b.displayName ?? '').toLowerCase()));
    return staff;
  } catch (e, st) {
    _log.error('eventStaff fetch error', e, st);
    throw e.toAppError();
  }
});

// [ALLC-ROLE] The caller's own staff grant for an event (null if not staff).
final myEventStaffScopeProvider = FutureProvider.autoDispose
    .family<AlleyCatEventStaff?, String>((ref, eventId) async {
  final uid = SupabaseConfig.currentUser?.id;
  if (uid == null) return null;

  try {
    final rows = (await SupabaseConfig.client
        .from(SupabaseSchema.alleycatEventStaff)
        .select()
        .eq(SupabaseSchema.colEventId, eventId)
        .eq(SupabaseSchema.colUserId, uid)
        .limit(1)) as List<dynamic>?;

    if (rows == null || rows.isEmpty) return null;
    final row = rows.first;
    if (row is! Map<String, dynamic>) return null;
    return AlleyCatEventStaff.fromJson(row);
  } catch (e, st) {
    _log.error('myEventStaffScope fetch error', e, st);
    throw e.toAppError();
  }
});

// [ALLC-ROLE] Staff events for the caller — RLS returns only the caller's own
// staff rows. Powers the hub header entry and the non-admin single-event bypass.
class AlleyCatStaffEventEntry {
  const AlleyCatStaffEventEntry({required this.eventId, required this.name});

  final String eventId;
  final String name;
}

final myStaffEventsProvider =
    FutureProvider.autoDispose<List<AlleyCatStaffEventEntry>>((ref) async {
  final uid = SupabaseConfig.currentUser?.id;
  if (uid == null) return const [];

  try {
    final rows = (await SupabaseConfig.client
        .from(SupabaseSchema.alleycatEventStaff)
        .select('${SupabaseSchema.colEventId}, '
            '${SupabaseSchema.alleycatEvents}(${SupabaseSchema.colName})')
        .eq(SupabaseSchema.colUserId, uid)) as List<dynamic>?;

    final entries = <AlleyCatStaffEventEntry>[];
    for (final row in rows ?? []) {
      if (row is! Map<String, dynamic>) continue;
      final eventId = row[SupabaseSchema.colEventId] as String?;
      if (eventId == null || eventId.isEmpty) continue;
      final event = row[SupabaseSchema.alleycatEvents];
      final name =
          event is Map ? (event[SupabaseSchema.colName] as String? ?? '') : '';
      entries.add(AlleyCatStaffEventEntry(eventId: eventId, name: name));
    }
    return entries;
  } catch (e, st) {
    _log.error('my staff events fetch error', e, st);
    return const [];
  }
});
