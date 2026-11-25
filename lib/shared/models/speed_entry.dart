import 'package:freezed_annotation/freezed_annotation.dart';

part 'speed_entry.freezed.dart';
part 'speed_entry.g.dart';

// [TRACK-002]
@freezed
abstract class SpeedEntry with _$SpeedEntry {
  const factory SpeedEntry({
    required DateTime timestamp,
    required double speed,
  }) = _SpeedEntry;

  factory SpeedEntry.fromJson(Map<String, dynamic> json) =>
      _$SpeedEntryFromJson(json);
}
