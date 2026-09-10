// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'alleycat_event_staff.freezed.dart';

// [ALLC-ROLE] A per-event staff grant. `scope == 'all'` may scan any
// checkpoint; `scope == 'checkpoint'` is limited to `checkpointId`.
@freezed
sealed class AlleyCatEventStaff with _$AlleyCatEventStaff {
  const factory AlleyCatEventStaff({
    required String userId,
    required String eventId,
    required String scope,
    String? checkpointId,
    DateTime? grantedAt,
    String? displayName,
    String? avatarUrl,
  }) = _AlleyCatEventStaff;

  factory AlleyCatEventStaff.fromJson(Map<String, dynamic> json) {
    return AlleyCatEventStaff(
      userId: json['user_id'] as String,
      eventId: json['event_id'] as String,
      scope: json['scope'] as String? ?? 'all',
      checkpointId: json['checkpoint_id'] as String?,
      grantedAt: _parseDt(json['granted_at']),
      displayName: json['display_name'] as String?,
      avatarUrl: json['avatar_url'] as String?,
    );
  }
}

enum AlleyCatStaffScope { all, checkpoint }

extension AlleyCatEventStaffScopeX on AlleyCatEventStaff {
  AlleyCatStaffScope? get scopeEnum => alleyCatStaffScopeFromDb(scope);
}

AlleyCatStaffScope? alleyCatStaffScopeFromDb(String? raw) {
  switch (raw) {
    case 'all':
      return AlleyCatStaffScope.all;
    case 'checkpoint':
      return AlleyCatStaffScope.checkpoint;
    default:
      return null;
  }
}

String alleyCatStaffScopeToDb(AlleyCatStaffScope scope) {
  switch (scope) {
    case AlleyCatStaffScope.all:
      return 'all';
    case AlleyCatStaffScope.checkpoint:
      return 'checkpoint';
  }
}

DateTime? _parseDt(dynamic raw) =>
    raw is String ? DateTime.tryParse(raw) : null;
