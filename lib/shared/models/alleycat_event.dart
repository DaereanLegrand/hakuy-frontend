// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'event.dart';

part 'alleycat_event.freezed.dart';

// [ALLC-003] AlleyCat is an instantiation of the generic [Event] shape.
@freezed
sealed class AlleyCatEvent with _$AlleyCatEvent implements Event {
  const factory AlleyCatEvent({
    required String id,
    required String name,
    String? description,
    required DateTime startsAt,
    required DateTime endsAt,
    required String status,
    required bool isActive,
    // [ALLC-QR] Event-level QR master switch (per-checkpoint override exists).
    @Default(false) bool qrEnabled,
    // [ALLC-ROUTE] Route shape: 'loop' (start == finish) or 'point_to_point'
    // (start and finish are different checkpoints).
    @Default('loop') String routeType,
  }) = _AlleyCatEvent;

  factory AlleyCatEvent.fromJson(Map<String, dynamic> json) {
    return AlleyCatEvent(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      startsAt: DateTime.tryParse(json['starts_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      endsAt: DateTime.tryParse(json['ends_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      status: json['status'] as String? ?? 'live',
      isActive: json['is_active'] as bool? ?? true,
      qrEnabled: json['qr_enabled'] as bool? ?? false,
      routeType: json['route_type'] as String? ?? 'loop',
    );
  }
}

extension AlleyCatEventStatusX on AlleyCatEvent {
  /// [ALLC-SEC-005] The rally window evaluated against a SERVER-synced clock.
  /// A desynced device clock must never make a live event look closed (which
  /// would stall the timer and disable check-in scanning).
  bool isLiveAt(DateTime nowUtc) =>
      status == 'live' && nowUtc.isAfter(startsAt) && nowUtc.isBefore(endsAt);

  /// [ALLC-QR] Backend-open window: participation (registration + arrival
  /// stamping) is allowed from [startsAt] minus [activationMinutes] through
  /// [endsAt] for a live event. Mirrors `qr.activation_minutes_before`. Unlike
  /// [isLiveAt] the boundary instants are inclusive, so a scan exactly at the
  /// activation edge is accepted.
  bool isOpenAt(DateTime nowUtc, {int activationMinutes = 0}) {
    if (status != 'live') return false;
    final opensAt = startsAt.subtract(Duration(minutes: activationMinutes));
    return !nowUtc.isBefore(opensAt) && !nowUtc.isAfter(endsAt);
  }

  bool get isLive => isLiveAt(DateTime.now().toUtc());

  // [ALLC-ROUTE] The finish line is the start checkpoint for a loop.
  bool get isLoop => routeType != 'point_to_point';
  bool get isPointToPoint => routeType == 'point_to_point';
}
