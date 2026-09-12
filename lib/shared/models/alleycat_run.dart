// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'alleycat_run.freezed.dart';

// [ALLC-005] A participant run (one per event+user), as returned by the
// `alleycat_runs` table and the `alleycat_start` RPC.
@freezed
sealed class AlleyCatRun with _$AlleyCatRun {
  const factory AlleyCatRun({
    required String runId,
    required String status,
    DateTime? startedAt,
    DateTime? finishedAt,
    int? totalSeconds,
    double? distanceM,
    double? elevationGainM,
    String? rideId,
    // [ALLC-QR] Arrival (GPS) vs confirmation (staff scan) split.
    DateTime? arrivedAt,
    String? confirmedByUserId,
    // Fields from the `alleycat_start` response.
    String? eventId,
    String? eventName,
    int? checkpointCount,
    int? remaining,
  }) = _AlleyCatRun;

  factory AlleyCatRun.fromJson(Map<String, dynamic> json) {
    return AlleyCatRun(
      runId: json['run_id'] as String,
      status: json['status'] as String? ?? 'active',
      startedAt: _parseDt(json['started_at']),
      finishedAt: _parseDt(json['finished_at']),
      totalSeconds: (json['total_seconds'] as num?)?.toInt(),
      distanceM: (json['distance_m'] as num?)?.toDouble(),
      elevationGainM: (json['elevation_gain_m'] as num?)?.toDouble(),
      rideId: json['ride_id'] as String?,
      arrivedAt: _parseDt(json['arrived_at']),
      confirmedByUserId: json['confirmed_by_user_id'] as String?,
      eventId: json['event_id'] as String?,
      eventName: json['event_name'] as String?,
      checkpointCount: (json['checkpoint_count'] as num?)?.toInt(),
      remaining: (json['remaining'] as num?)?.toInt(),
    );
  }
}

DateTime? _parseDt(dynamic raw) =>
    raw is String ? DateTime.tryParse(raw) : null;

extension AlleyCatRunStatusX on AlleyCatRun {
  bool get isActive => status == 'active';
  bool get isFinished => status == 'finished';
  bool get isAbandoned => status == 'abandoned';
}
