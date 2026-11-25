// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'leaderboard_entry.freezed.dart';
part 'leaderboard_entry.g.dart';

@freezed
abstract class LeaderboardEntry with _$LeaderboardEntry {
  const factory LeaderboardEntry({
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'display_name') String? displayName,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'max_speed_kmh') @Default(0.0) double maxSpeedKmh,
    @JsonKey(name: 'total_distance_m') @Default(0.0) double totalDistanceM,
    @JsonKey(name: 'total_elevation_m') @Default(0.0) double totalElevationM,
    @JsonKey(name: 'prisma_count') @Default(0) int prismaCount,
    @JsonKey(name: 'shard_total') @Default(0) int shardTotal,
    @Default(0) int rank,
    @JsonKey(name: 'beast_mode_unlocked') @Default(false) bool beastModeUnlocked,
  }) = _LeaderboardEntry;
  const LeaderboardEntry._();

  factory LeaderboardEntry.fromJson(Map<String, dynamic> json) =>
      _$LeaderboardEntryFromJson(json);

  double get score {
    return (maxSpeedKmh * 0.25) +
           (totalDistanceM / 1000 * 0.25) +
           (totalElevationM * 0.20) +
           (prismaCount * 10 * 0.15) +
           (shardTotal * 0.15);
  }

  LeaderboardEntry withRank(int newRank) => copyWith(rank: newRank);
}
