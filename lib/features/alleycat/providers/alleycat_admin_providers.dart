import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/supabase_schema.dart';
import '../../../core/errors/app_error.dart';
import '../../../core/extensions/error_mapper.dart';
import '../../../core/utils/app_logger.dart';
import '../../../shared/models/alleycat_event.dart';
import '../../../shared/models/alleycat_event_staff.dart';
import '../../../shared/models/alleycat_event_stats.dart';
import '../../../shared/services/supabase_config.dart';

final _log = AppLogger('AlleyCatAdmin');

// [ALLC-ROLE] Backend-authoritative status codes returned by the admin RPCs.
enum AdminRpcStatus {
  ok,
  notAdmin,
  notDraft,
  notFound,
  invalid,
  eventClosed,
  error,
}

AdminRpcStatus adminStatusFromMap(Map? map) {
  switch (map?['status'] as String?) {
    case 'ok':
      return AdminRpcStatus.ok;
    case 'not_admin':
      return AdminRpcStatus.notAdmin;
    case 'not_draft':
      return AdminRpcStatus.notDraft;
    case 'not_found':
      return AdminRpcStatus.notFound;
    case 'invalid_request':
    case 'invalid':
      return AdminRpcStatus.invalid;
    case 'event_closed':
      return AdminRpcStatus.eventClosed;
    default:
      return AdminRpcStatus.error;
  }
}

// [ALLC-ROLE] Typed wrapper around an admin RPC response.
class AdminRpcResult<T> {
  const AdminRpcResult(this.status, {this.data, this.error});

  final AdminRpcStatus status;
  final T? data;
  final AppError? error;

  bool get isOk => status == AdminRpcStatus.ok;
}

Map<String, dynamic>? _asMap(dynamic raw) {
  if (raw is Map<String, dynamic>) return raw;
  if (raw is Map) return raw.cast<String, dynamic>();
  return null;
}

// [ALLC-ROLE] Explicit failure funnel: log the raw error and carry the mapped
// AppError so callers can render it without re-mapping.
AdminRpcResult<T> _failure<T>(String op, Object e, StackTrace st) {
  _log.error('$op error', e, st);
  return AdminRpcResult(AdminRpcStatus.error, error: e.toAppError());
}

AdminRpcResult<void> _voidResult(Map<String, dynamic>? map) {
  // A missing json body with no thrown exception means the RPC succeeded.
  if (map == null) return const AdminRpcResult(AdminRpcStatus.ok);
  return AdminRpcResult(adminStatusFromMap(map));
}

// [ALLC-ROLE] All events, drafts included, newest first (admin console source).
class AlleycatAdminEventsNotifier extends AsyncNotifier<List<AlleyCatEvent>> {
  @override
  Future<List<AlleyCatEvent>> build() async {
    try {
      final rows = (await SupabaseConfig.client
          .from(SupabaseSchema.alleycatEvents)
          .select()
          .order(SupabaseSchema.colStartsAt, ascending: false)
          .limit(200)) as List<dynamic>?;

      final events = <AlleyCatEvent>[];
      for (final row in rows ?? []) {
        if (row is! Map<String, dynamic>) continue;
        final event = AlleyCatEvent.fromJson(row);
        if (event.id.isEmpty) continue;
        events.add(event);
      }
      return events;
    } catch (e, st) {
      _log.error('admin events fetch error', e, st);
      throw e.toAppError();
    }
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async => await build());
  }
}

final alleycatAdminEventsProvider =
    AsyncNotifierProvider<AlleycatAdminEventsNotifier, List<AlleyCatEvent>>(
  AlleycatAdminEventsNotifier.new,
);

// [ALLC-ROLE] Admin mutation surface. Every method is backend-authorized; the
// returned status is the contract with the SQL functions.
class AlleycatEventAdminService {
  Future<AdminRpcResult<String?>> createEvent({
    required String name,
    String? description,
    required DateTime startsAt,
    required DateTime endsAt,
    required bool qrEnabled,
    String routeType = 'loop',
  }) async {
    try {
      final map = await _rpc(SupabaseSchema.alleycatCreateEvent, {
        'p_name': name,
        'p_description': description,
        'p_starts_at': startsAt.toUtc().toIso8601String(),
        'p_ends_at': endsAt.toUtc().toIso8601String(),
        'p_qr_enabled': qrEnabled,
        'p_route_type': routeType,
      });
      final status = adminStatusFromMap(map);
      final eventId = (map?['eventId'] ?? map?['event_id']) as String?;
      return AdminRpcResult(status, data: eventId);
    } catch (e, st) {
      return _failure('createEvent', e, st);
    }
  }

  Future<AdminRpcResult<void>> updateEvent({
    required String eventId,
    required String name,
    String? description,
    required DateTime startsAt,
    required DateTime endsAt,
    String routeType = 'loop',
  }) async {
    try {
      final map = await _rpc(SupabaseSchema.alleycatUpdateEvent, {
        'p_event_id': eventId,
        'p_name': name,
        'p_description': description,
        'p_starts_at': startsAt.toUtc().toIso8601String(),
        'p_ends_at': endsAt.toUtc().toIso8601String(),
        'p_route_type': routeType,
      });
      return _voidResult(map);
    } catch (e, st) {
      return _failure('updateEvent', e, st);
    }
  }

  Future<AdminRpcResult<void>> publishEvent(String eventId) async {
    try {
      final map = await _rpc(SupabaseSchema.alleycatPublishEvent, {
        'p_event_id': eventId,
      });
      return _voidResult(map);
    } catch (e, st) {
      return _failure('publishEvent', e, st);
    }
  }

  Future<AdminRpcResult<void>> upsertCheckpoint({
    required String eventId,
    String? checkpointId,
    required String name,
    String? description,
    required double lat,
    required double lng,
    required double radiusM,
    required int sortOrder,
    required bool isStart,
    bool isFinish = false,
  }) async {
    try {
      final map = await _rpc(SupabaseSchema.alleycatUpsertCheckpoint, {
        'p_event_id': eventId,
        'p_checkpoint_id': checkpointId,
        'p_name': name,
        'p_description': description,
        'p_lat': lat,
        'p_lng': lng,
        'p_radius_m': radiusM,
        'p_sort_order': sortOrder,
        'p_is_start': isStart,
        'p_is_finish': isFinish,
      });
      return _voidResult(map);
    } catch (e, st) {
      return _failure('upsertCheckpoint', e, st);
    }
  }

  Future<AdminRpcResult<void>> deleteCheckpoint(String checkpointId) async {
    try {
      final map = await _rpc(SupabaseSchema.alleycatDeleteCheckpoint, {
        'p_checkpoint_id': checkpointId,
      });
      return _voidResult(map);
    } catch (e, st) {
      return _failure('deleteCheckpoint', e, st);
    }
  }

  Future<AdminRpcResult<void>> assignStaff({
    required String eventId,
    required String userId,
    required AlleyCatStaffScope scope,
    String? checkpointId,
  }) async {
    try {
      final map = await _rpc(SupabaseSchema.alleycatAssignStaff, {
        'p_event_id': eventId,
        'p_user_id': userId,
        'p_scope': alleyCatStaffScopeToDb(scope),
        'p_checkpoint_id': checkpointId,
      });
      return _voidResult(map);
    } catch (e, st) {
      return _failure('assignStaff', e, st);
    }
  }

  Future<AdminRpcResult<void>> removeStaff({
    required String eventId,
    required String userId,
  }) async {
    try {
      final map = await _rpc(SupabaseSchema.alleycatRemoveStaff, {
        'p_event_id': eventId,
        'p_user_id': userId,
      });
      return _voidResult(map);
    } catch (e, st) {
      return _failure('removeStaff', e, st);
    }
  }

  Future<Map<String, dynamic>?> _rpc(
    String function,
    Map<String, dynamic> params,
  ) async {
    final res = await SupabaseConfig.client.rpc(function, params: params);
    return _asMap(res);
  }
}

final alleycatEventAdminProvider =
    Provider<AlleycatEventAdminService>((ref) => AlleycatEventAdminService());

// [ALLC-009] Read-only detail for one event. Single RPC (`alleycat_event_stats`)
// returns event meta + checkpoints + staff + registered + standings; the SQL
// function authorizes the caller (staff or admin) and returns `not_staff` /
// `not_found` instead of throwing. Invalidate after any staff/checkpoint
// mutation so the detail screen converges on the server state.
final alleycatEventStatsProvider = FutureProvider.autoDispose
    .family<AlleyCatEventStats, String>((ref, eventId) async {
  try {
    final raw = await SupabaseConfig.client.rpc(
        SupabaseSchema.alleycatEventStats,
        params: {'p_event_id': eventId});
    final map = _asMap(raw);
    if (map == null) throw const ServerError();
    return AlleyCatEventStats.fromJson(map);
  } catch (e, st) {
    _log.error('event stats fetch error', e, st);
    throw e.toAppError();
  }
});
