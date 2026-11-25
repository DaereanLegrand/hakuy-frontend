// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'prisma_cooldown.freezed.dart';
part 'prisma_cooldown.g.dart';

@freezed
// [MAPD-004]
abstract class PrismaCooldown with _$PrismaCooldown {
  const factory PrismaCooldown({
    @JsonKey(name: 'prisma_id') required String prismaId,
    @JsonKey(name: 'collected_at') required DateTime collectedAt,
    @JsonKey(name: 'respawn_hours') required int respawnHours,
  }) = _PrismaCooldown;
  const PrismaCooldown._();

  factory PrismaCooldown.fromJson(Map<String, dynamic> json) =>
      _$PrismaCooldownFromJson(json);

  DateTime get availableAt => collectedAt.add(Duration(hours: respawnHours));

  bool get isExpired => DateTime.now().toUtc().isAfter(availableAt);

  Duration get remaining => availableAt.difference(DateTime.now());
}
