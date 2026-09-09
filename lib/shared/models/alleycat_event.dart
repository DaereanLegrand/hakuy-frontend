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
    );
  }
}

extension AlleyCatEventStatusX on AlleyCatEvent {
  bool get isLive =>
      status == 'live' && DateTime.now().toUtc().isAfter(startsAt) && DateTime.now().toUtc().isBefore(endsAt);
}
