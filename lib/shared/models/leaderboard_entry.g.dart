// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaderboard_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LeaderboardEntryImpl _$$LeaderboardEntryImplFromJson(
        Map<String, dynamic> json) =>
    _$LeaderboardEntryImpl(
      userId: json['user_id'] as String,
      displayName: json['display_name'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      maxSpeedKmh: (json['max_speed_kmh'] as num?)?.toDouble() ?? 0.0,
      totalDistanceM: (json['total_distance_m'] as num?)?.toDouble() ?? 0.0,
      totalElevationM: (json['total_elevation_m'] as num?)?.toDouble() ?? 0.0,
      prismaCount: (json['prisma_count'] as num?)?.toInt() ?? 0,
      shardTotal: (json['shard_total'] as num?)?.toInt() ?? 0,
      rank: (json['rank'] as num?)?.toInt() ?? 0,
      beastModeUnlocked: json['beast_mode_unlocked'] as bool? ?? false,
    );

Map<String, dynamic> _$$LeaderboardEntryImplToJson(
        _$LeaderboardEntryImpl instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'display_name': instance.displayName,
      'avatar_url': instance.avatarUrl,
      'max_speed_kmh': instance.maxSpeedKmh,
      'total_distance_m': instance.totalDistanceM,
      'total_elevation_m': instance.totalElevationM,
      'prisma_count': instance.prismaCount,
      'shard_total': instance.shardTotal,
      'rank': instance.rank,
      'beast_mode_unlocked': instance.beastModeUnlocked,
    };
