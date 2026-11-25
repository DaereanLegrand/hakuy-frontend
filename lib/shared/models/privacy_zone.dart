// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'privacy_zone.freezed.dart';
part 'privacy_zone.g.dart';

@freezed
abstract class PrivacyZone with _$PrivacyZone {
  const factory PrivacyZone({
    required String id,
    required String name,
    required double latitude,
    required double longitude,
    @JsonKey(name: 'radius_m') @Default(100.0) double radiusM,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
  }) = _PrivacyZone;

  factory PrivacyZone.fromJson(Map<String, dynamic> json) =>
      _$PrivacyZoneFromJson(json);
}
