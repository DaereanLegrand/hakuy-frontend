// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'alleycat_event.freezed.dart';

// [ALLC-003]
@freezed
sealed class AlleyCatEvent with _$AlleyCatEvent {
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
    );
  }
}

extension AlleyCatEventStatusX on AlleyCatEvent {
  /// [ALLC-SEC-005] The rally window evaluated against a SERVER-synced clock.
  /// A desynced device clock must never make a live event look closed (which
  /// would stall the timer and disable check-in scanning).
  bool isLiveAt(DateTime nowUtc) =>
      status == 'live' && nowUtc.isAfter(startsAt) && nowUtc.isBefore(endsAt);

  bool get isLive => isLiveAt(DateTime.now().toUtc());
}
