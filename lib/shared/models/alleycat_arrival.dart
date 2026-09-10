// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'alleycat_arrival.freezed.dart';

// [ALLC-QR] A GPS arrival (pre-confirmation) at a checkpoint. Confirmation is
// a separate staff scan that stamps the visit's `confirmed_by_user_id`.
@freezed
sealed class AlleyCatArrival with _$AlleyCatArrival {
  const factory AlleyCatArrival({
    required String runId,
    required String checkpointId,
    required DateTime arrivedAt,
    required double latitude,
    required double longitude,
    double? accuracyM,
    double? distanceToTargetM,
  }) = _AlleyCatArrival;

  factory AlleyCatArrival.fromJson(Map<String, dynamic> json) {
    return AlleyCatArrival(
      runId: json['run_id'] as String,
      checkpointId: json['checkpoint_id'] as String,
      arrivedAt: DateTime.tryParse(json['arrived_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      // Accept both the model's `latitude`/`longitude` and the migration's
      // terse `lat`/`lng`; parse strictly (no fabricated 0,0 fallback).
      latitude: ((json['latitude'] ?? json['lat']) as num).toDouble(),
      longitude: ((json['longitude'] ?? json['lng']) as num).toDouble(),
      accuracyM: (json['accuracy_m'] as num?)?.toDouble(),
      distanceToTargetM: (json['distance_to_target_m'] as num?)?.toDouble(),
    );
  }
}
