import 'package:freezed_annotation/freezed_annotation.dart';

part 'privacy_zone.freezed.dart';
part 'privacy_zone.g.dart';

@freezed
class PrivacyZone with _$PrivacyZone {
  const factory PrivacyZone({
    required String id,
    required String name,
    required double latitude,
    required double longitude,
    @Default(100.0) double radiusM,
    @Default(true) bool isActive,
  }) = _PrivacyZone;

  factory PrivacyZone.fromJson(Map<String, dynamic> json) =>
      _$PrivacyZoneFromJson(json);
}
