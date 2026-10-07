// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

import '../../core/constants/app_constants.dart';
import '../utils/geography_parser.dart';

part 'alleycat_checkpoint.freezed.dart';

// [ALLC-004]
@freezed
sealed class AlleyCatCheckpoint with _$AlleyCatCheckpoint {
  const factory AlleyCatCheckpoint({
    required String id,
    required String eventId,
    required String name,
    String? description,
    // [ALLC-006] Optional station photo (public bucket alleycat_checkpoints).
    @JsonKey(name: 'image_url') String? imageUrl,
    // [S-CQ-007] parseGeography returns null on failure (never a fake 0,0).
    @JsonKey(fromJson: _parseGeography) required LatLng? location,
    @JsonKey(name: 'radius_m')
    @Default(AppConstants.alleycatCheckpointRadiusMeters)
    double radiusM,
    @JsonKey(name: 'sort_order') required int sortOrder,
    @JsonKey(name: 'is_start') required bool isStart,
    // [ALLC-ROUTE] The finish line: the start row for a loop, a distinct
    // station for a point-to-point event.
    @JsonKey(name: 'is_finish') @Default(false) bool isFinish,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
  }) = _AlleyCatCheckpoint;

  factory AlleyCatCheckpoint.fromJson(Map<String, dynamic> json) {
    return AlleyCatCheckpoint(
      id: json['id'] as String,
      eventId: json['event_id'] as String,
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      imageUrl: json['image_url'] as String?,
      location: _parseGeography(json['location']),
      radiusM: (json['radius_m'] as num?)?.toDouble() ??
          AppConstants.alleycatCheckpointRadiusMeters,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      isStart: json['is_start'] as bool? ?? false,
      isFinish: json['is_finish'] as bool? ?? false,
      isActive: json['is_active'] as bool? ?? true,
    );
  }
}

// [S-CQ-007]
LatLng? _parseGeography(dynamic raw) => parseGeography(raw);
