// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LeaderboardEntry _$LeaderboardEntryFromJson(Map<String, dynamic> json) {
  return _LeaderboardEntry.fromJson(json);
}

/// @nodoc
mixin _$LeaderboardEntry {
  @JsonKey(name: 'user_id')
  String get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'display_name')
  String? get displayName => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'max_speed_kmh')
  double get maxSpeedKmh => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_distance_m')
  double get totalDistanceM => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_elevation_m')
  double get totalElevationM => throw _privateConstructorUsedError;
  @JsonKey(name: 'prisma_count')
  int get prismaCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'shard_total')
  int get shardTotal => throw _privateConstructorUsedError;
  int get rank => throw _privateConstructorUsedError;
  @JsonKey(name: 'beast_mode_unlocked')
  bool get beastModeUnlocked => throw _privateConstructorUsedError;

  /// Serializes this LeaderboardEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LeaderboardEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LeaderboardEntryCopyWith<LeaderboardEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeaderboardEntryCopyWith<$Res> {
  factory $LeaderboardEntryCopyWith(
          LeaderboardEntry value, $Res Function(LeaderboardEntry) then) =
      _$LeaderboardEntryCopyWithImpl<$Res, LeaderboardEntry>;
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'display_name') String? displayName,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      @JsonKey(name: 'max_speed_kmh') double maxSpeedKmh,
      @JsonKey(name: 'total_distance_m') double totalDistanceM,
      @JsonKey(name: 'total_elevation_m') double totalElevationM,
      @JsonKey(name: 'prisma_count') int prismaCount,
      @JsonKey(name: 'shard_total') int shardTotal,
      int rank,
      @JsonKey(name: 'beast_mode_unlocked') bool beastModeUnlocked});
}

/// @nodoc
class _$LeaderboardEntryCopyWithImpl<$Res, $Val extends LeaderboardEntry>
    implements $LeaderboardEntryCopyWith<$Res> {
  _$LeaderboardEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LeaderboardEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? displayName = freezed,
    Object? avatarUrl = freezed,
    Object? maxSpeedKmh = null,
    Object? totalDistanceM = null,
    Object? totalElevationM = null,
    Object? prismaCount = null,
    Object? shardTotal = null,
    Object? rank = null,
    Object? beastModeUnlocked = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      maxSpeedKmh: null == maxSpeedKmh
          ? _value.maxSpeedKmh
          : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      totalDistanceM: null == totalDistanceM
          ? _value.totalDistanceM
          : totalDistanceM // ignore: cast_nullable_to_non_nullable
              as double,
      totalElevationM: null == totalElevationM
          ? _value.totalElevationM
          : totalElevationM // ignore: cast_nullable_to_non_nullable
              as double,
      prismaCount: null == prismaCount
          ? _value.prismaCount
          : prismaCount // ignore: cast_nullable_to_non_nullable
              as int,
      shardTotal: null == shardTotal
          ? _value.shardTotal
          : shardTotal // ignore: cast_nullable_to_non_nullable
              as int,
      rank: null == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as int,
      beastModeUnlocked: null == beastModeUnlocked
          ? _value.beastModeUnlocked
          : beastModeUnlocked // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LeaderboardEntryImplCopyWith<$Res>
    implements $LeaderboardEntryCopyWith<$Res> {
  factory _$$LeaderboardEntryImplCopyWith(_$LeaderboardEntryImpl value,
          $Res Function(_$LeaderboardEntryImpl) then) =
      __$$LeaderboardEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'user_id') String userId,
      @JsonKey(name: 'display_name') String? displayName,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      @JsonKey(name: 'max_speed_kmh') double maxSpeedKmh,
      @JsonKey(name: 'total_distance_m') double totalDistanceM,
      @JsonKey(name: 'total_elevation_m') double totalElevationM,
      @JsonKey(name: 'prisma_count') int prismaCount,
      @JsonKey(name: 'shard_total') int shardTotal,
      int rank,
      @JsonKey(name: 'beast_mode_unlocked') bool beastModeUnlocked});
}

/// @nodoc
class __$$LeaderboardEntryImplCopyWithImpl<$Res>
    extends _$LeaderboardEntryCopyWithImpl<$Res, _$LeaderboardEntryImpl>
    implements _$$LeaderboardEntryImplCopyWith<$Res> {
  __$$LeaderboardEntryImplCopyWithImpl(_$LeaderboardEntryImpl _value,
      $Res Function(_$LeaderboardEntryImpl) _then)
      : super(_value, _then);

  /// Create a copy of LeaderboardEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? displayName = freezed,
    Object? avatarUrl = freezed,
    Object? maxSpeedKmh = null,
    Object? totalDistanceM = null,
    Object? totalElevationM = null,
    Object? prismaCount = null,
    Object? shardTotal = null,
    Object? rank = null,
    Object? beastModeUnlocked = null,
  }) {
    return _then(_$LeaderboardEntryImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      maxSpeedKmh: null == maxSpeedKmh
          ? _value.maxSpeedKmh
          : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      totalDistanceM: null == totalDistanceM
          ? _value.totalDistanceM
          : totalDistanceM // ignore: cast_nullable_to_non_nullable
              as double,
      totalElevationM: null == totalElevationM
          ? _value.totalElevationM
          : totalElevationM // ignore: cast_nullable_to_non_nullable
              as double,
      prismaCount: null == prismaCount
          ? _value.prismaCount
          : prismaCount // ignore: cast_nullable_to_non_nullable
              as int,
      shardTotal: null == shardTotal
          ? _value.shardTotal
          : shardTotal // ignore: cast_nullable_to_non_nullable
              as int,
      rank: null == rank
          ? _value.rank
          : rank // ignore: cast_nullable_to_non_nullable
              as int,
      beastModeUnlocked: null == beastModeUnlocked
          ? _value.beastModeUnlocked
          : beastModeUnlocked // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LeaderboardEntryImpl extends _LeaderboardEntry {
  const _$LeaderboardEntryImpl(
      {@JsonKey(name: 'user_id') required this.userId,
      @JsonKey(name: 'display_name') this.displayName,
      @JsonKey(name: 'avatar_url') this.avatarUrl,
      @JsonKey(name: 'max_speed_kmh') this.maxSpeedKmh = 0.0,
      @JsonKey(name: 'total_distance_m') this.totalDistanceM = 0.0,
      @JsonKey(name: 'total_elevation_m') this.totalElevationM = 0.0,
      @JsonKey(name: 'prisma_count') this.prismaCount = 0,
      @JsonKey(name: 'shard_total') this.shardTotal = 0,
      this.rank = 0,
      @JsonKey(name: 'beast_mode_unlocked') this.beastModeUnlocked = false})
      : super._();

  factory _$LeaderboardEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeaderboardEntryImplFromJson(json);

  @override
  @JsonKey(name: 'user_id')
  final String userId;
  @override
  @JsonKey(name: 'display_name')
  final String? displayName;
  @override
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;
  @override
  @JsonKey(name: 'max_speed_kmh')
  final double maxSpeedKmh;
  @override
  @JsonKey(name: 'total_distance_m')
  final double totalDistanceM;
  @override
  @JsonKey(name: 'total_elevation_m')
  final double totalElevationM;
  @override
  @JsonKey(name: 'prisma_count')
  final int prismaCount;
  @override
  @JsonKey(name: 'shard_total')
  final int shardTotal;
  @override
  @JsonKey()
  final int rank;
  @override
  @JsonKey(name: 'beast_mode_unlocked')
  final bool beastModeUnlocked;

  @override
  String toString() {
    return 'LeaderboardEntry(userId: $userId, displayName: $displayName, avatarUrl: $avatarUrl, maxSpeedKmh: $maxSpeedKmh, totalDistanceM: $totalDistanceM, totalElevationM: $totalElevationM, prismaCount: $prismaCount, shardTotal: $shardTotal, rank: $rank, beastModeUnlocked: $beastModeUnlocked)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeaderboardEntryImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.maxSpeedKmh, maxSpeedKmh) ||
                other.maxSpeedKmh == maxSpeedKmh) &&
            (identical(other.totalDistanceM, totalDistanceM) ||
                other.totalDistanceM == totalDistanceM) &&
            (identical(other.totalElevationM, totalElevationM) ||
                other.totalElevationM == totalElevationM) &&
            (identical(other.prismaCount, prismaCount) ||
                other.prismaCount == prismaCount) &&
            (identical(other.shardTotal, shardTotal) ||
                other.shardTotal == shardTotal) &&
            (identical(other.rank, rank) || other.rank == rank) &&
            (identical(other.beastModeUnlocked, beastModeUnlocked) ||
                other.beastModeUnlocked == beastModeUnlocked));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      userId,
      displayName,
      avatarUrl,
      maxSpeedKmh,
      totalDistanceM,
      totalElevationM,
      prismaCount,
      shardTotal,
      rank,
      beastModeUnlocked);

  /// Create a copy of LeaderboardEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LeaderboardEntryImplCopyWith<_$LeaderboardEntryImpl> get copyWith =>
      __$$LeaderboardEntryImplCopyWithImpl<_$LeaderboardEntryImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LeaderboardEntryImplToJson(
      this,
    );
  }
}

abstract class _LeaderboardEntry extends LeaderboardEntry {
  const factory _LeaderboardEntry(
          {@JsonKey(name: 'user_id') required final String userId,
          @JsonKey(name: 'display_name') final String? displayName,
          @JsonKey(name: 'avatar_url') final String? avatarUrl,
          @JsonKey(name: 'max_speed_kmh') final double maxSpeedKmh,
          @JsonKey(name: 'total_distance_m') final double totalDistanceM,
          @JsonKey(name: 'total_elevation_m') final double totalElevationM,
          @JsonKey(name: 'prisma_count') final int prismaCount,
          @JsonKey(name: 'shard_total') final int shardTotal,
          final int rank,
          @JsonKey(name: 'beast_mode_unlocked') final bool beastModeUnlocked}) =
      _$LeaderboardEntryImpl;
  const _LeaderboardEntry._() : super._();

  factory _LeaderboardEntry.fromJson(Map<String, dynamic> json) =
      _$LeaderboardEntryImpl.fromJson;

  @override
  @JsonKey(name: 'user_id')
  String get userId;
  @override
  @JsonKey(name: 'display_name')
  String? get displayName;
  @override
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl;
  @override
  @JsonKey(name: 'max_speed_kmh')
  double get maxSpeedKmh;
  @override
  @JsonKey(name: 'total_distance_m')
  double get totalDistanceM;
  @override
  @JsonKey(name: 'total_elevation_m')
  double get totalElevationM;
  @override
  @JsonKey(name: 'prisma_count')
  int get prismaCount;
  @override
  @JsonKey(name: 'shard_total')
  int get shardTotal;
  @override
  int get rank;
  @override
  @JsonKey(name: 'beast_mode_unlocked')
  bool get beastModeUnlocked;

  /// Create a copy of LeaderboardEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LeaderboardEntryImplCopyWith<_$LeaderboardEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
