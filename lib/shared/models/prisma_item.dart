// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'prisma_item.freezed.dart';

@freezed
// [MAPD-003]
class PrismaItem with _$PrismaItem {
  const factory PrismaItem({
    required String id,
    @JsonKey(fromJson: _parseGeography) required LatLng location,
    @Default('bronce') String rarity,
    String? shape,
    @JsonKey(name: 'shard_value') @Default(0) int shardValue,
    @JsonKey(name: 'respawn_hours') @Default(1) int respawnHours,
  }) = _PrismaItem;

  factory PrismaItem.fromJson(Map<String, dynamic> json) {
    return PrismaItem(
      id: json['id'] as String,
      location: _parseGeography(json['location']),
      rarity: json['rarity'] as String? ?? 'bronce',
      shape: json['shape'] as String?,
      shardValue: (json['shard_value'] as num?)?.toInt() ?? 0,
      respawnHours: (json['respawn_hours'] as num?)?.toInt() ?? 1,
    );
  }
}

LatLng _parseGeography(dynamic raw) {
  if (raw == null) return const LatLng(0, 0);
  if (raw is Map<String, dynamic>) {
    final coords = raw['coordinates'] as List<dynamic>?;
    if (coords != null && coords.length >= 2) {
      return LatLng((coords[1] as num).toDouble(), (coords[0] as num).toDouble());
    }
    return const LatLng(0, 0);
  }
  return const LatLng(0, 0);
}
