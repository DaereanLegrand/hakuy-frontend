// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaderboard_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaderboardEntry {

@JsonKey(name: 'user_id') String get userId;@JsonKey(name: 'display_name') String? get displayName;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'max_speed_kmh') double get maxSpeedKmh;@JsonKey(name: 'total_distance_m') double get totalDistanceM;@JsonKey(name: 'total_elevation_m') double get totalElevationM;@JsonKey(name: 'prisma_count') int get prismaCount;@JsonKey(name: 'shard_total') int get shardTotal; int get rank;@JsonKey(name: 'beast_mode_unlocked') bool get beastModeUnlocked;
/// Create a copy of LeaderboardEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaderboardEntryCopyWith<LeaderboardEntry> get copyWith => _$LeaderboardEntryCopyWithImpl<LeaderboardEntry>(this as LeaderboardEntry, _$identity);

  /// Serializes this LeaderboardEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaderboardEntry&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.maxSpeedKmh, maxSpeedKmh) || other.maxSpeedKmh == maxSpeedKmh)&&(identical(other.totalDistanceM, totalDistanceM) || other.totalDistanceM == totalDistanceM)&&(identical(other.totalElevationM, totalElevationM) || other.totalElevationM == totalElevationM)&&(identical(other.prismaCount, prismaCount) || other.prismaCount == prismaCount)&&(identical(other.shardTotal, shardTotal) || other.shardTotal == shardTotal)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.beastModeUnlocked, beastModeUnlocked) || other.beastModeUnlocked == beastModeUnlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,displayName,avatarUrl,maxSpeedKmh,totalDistanceM,totalElevationM,prismaCount,shardTotal,rank,beastModeUnlocked);

@override
String toString() {
  return 'LeaderboardEntry(userId: $userId, displayName: $displayName, avatarUrl: $avatarUrl, maxSpeedKmh: $maxSpeedKmh, totalDistanceM: $totalDistanceM, totalElevationM: $totalElevationM, prismaCount: $prismaCount, shardTotal: $shardTotal, rank: $rank, beastModeUnlocked: $beastModeUnlocked)';
}


}

/// @nodoc
abstract mixin class $LeaderboardEntryCopyWith<$Res>  {
  factory $LeaderboardEntryCopyWith(LeaderboardEntry value, $Res Function(LeaderboardEntry) _then) = _$LeaderboardEntryCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'display_name') String? displayName,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'max_speed_kmh') double maxSpeedKmh,@JsonKey(name: 'total_distance_m') double totalDistanceM,@JsonKey(name: 'total_elevation_m') double totalElevationM,@JsonKey(name: 'prisma_count') int prismaCount,@JsonKey(name: 'shard_total') int shardTotal, int rank,@JsonKey(name: 'beast_mode_unlocked') bool beastModeUnlocked
});




}
/// @nodoc
class _$LeaderboardEntryCopyWithImpl<$Res>
    implements $LeaderboardEntryCopyWith<$Res> {
  _$LeaderboardEntryCopyWithImpl(this._self, this._then);

  final LeaderboardEntry _self;
  final $Res Function(LeaderboardEntry) _then;

/// Create a copy of LeaderboardEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? displayName = freezed,Object? avatarUrl = freezed,Object? maxSpeedKmh = null,Object? totalDistanceM = null,Object? totalElevationM = null,Object? prismaCount = null,Object? shardTotal = null,Object? rank = null,Object? beastModeUnlocked = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,maxSpeedKmh: null == maxSpeedKmh ? _self.maxSpeedKmh : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,totalDistanceM: null == totalDistanceM ? _self.totalDistanceM : totalDistanceM // ignore: cast_nullable_to_non_nullable
as double,totalElevationM: null == totalElevationM ? _self.totalElevationM : totalElevationM // ignore: cast_nullable_to_non_nullable
as double,prismaCount: null == prismaCount ? _self.prismaCount : prismaCount // ignore: cast_nullable_to_non_nullable
as int,shardTotal: null == shardTotal ? _self.shardTotal : shardTotal // ignore: cast_nullable_to_non_nullable
as int,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,beastModeUnlocked: null == beastModeUnlocked ? _self.beastModeUnlocked : beastModeUnlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaderboardEntry].
extension LeaderboardEntryPatterns on LeaderboardEntry {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaderboardEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaderboardEntry() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaderboardEntry value)  $default,){
final _that = this;
switch (_that) {
case _LeaderboardEntry():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaderboardEntry value)?  $default,){
final _that = this;
switch (_that) {
case _LeaderboardEntry() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'display_name')  String? displayName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'max_speed_kmh')  double maxSpeedKmh, @JsonKey(name: 'total_distance_m')  double totalDistanceM, @JsonKey(name: 'total_elevation_m')  double totalElevationM, @JsonKey(name: 'prisma_count')  int prismaCount, @JsonKey(name: 'shard_total')  int shardTotal,  int rank, @JsonKey(name: 'beast_mode_unlocked')  bool beastModeUnlocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaderboardEntry() when $default != null:
return $default(_that.userId,_that.displayName,_that.avatarUrl,_that.maxSpeedKmh,_that.totalDistanceM,_that.totalElevationM,_that.prismaCount,_that.shardTotal,_that.rank,_that.beastModeUnlocked);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'display_name')  String? displayName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'max_speed_kmh')  double maxSpeedKmh, @JsonKey(name: 'total_distance_m')  double totalDistanceM, @JsonKey(name: 'total_elevation_m')  double totalElevationM, @JsonKey(name: 'prisma_count')  int prismaCount, @JsonKey(name: 'shard_total')  int shardTotal,  int rank, @JsonKey(name: 'beast_mode_unlocked')  bool beastModeUnlocked)  $default,) {final _that = this;
switch (_that) {
case _LeaderboardEntry():
return $default(_that.userId,_that.displayName,_that.avatarUrl,_that.maxSpeedKmh,_that.totalDistanceM,_that.totalElevationM,_that.prismaCount,_that.shardTotal,_that.rank,_that.beastModeUnlocked);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'user_id')  String userId, @JsonKey(name: 'display_name')  String? displayName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'max_speed_kmh')  double maxSpeedKmh, @JsonKey(name: 'total_distance_m')  double totalDistanceM, @JsonKey(name: 'total_elevation_m')  double totalElevationM, @JsonKey(name: 'prisma_count')  int prismaCount, @JsonKey(name: 'shard_total')  int shardTotal,  int rank, @JsonKey(name: 'beast_mode_unlocked')  bool beastModeUnlocked)?  $default,) {final _that = this;
switch (_that) {
case _LeaderboardEntry() when $default != null:
return $default(_that.userId,_that.displayName,_that.avatarUrl,_that.maxSpeedKmh,_that.totalDistanceM,_that.totalElevationM,_that.prismaCount,_that.shardTotal,_that.rank,_that.beastModeUnlocked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaderboardEntry extends LeaderboardEntry {
  const _LeaderboardEntry({@JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'display_name') this.displayName, @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'max_speed_kmh') this.maxSpeedKmh = 0.0, @JsonKey(name: 'total_distance_m') this.totalDistanceM = 0.0, @JsonKey(name: 'total_elevation_m') this.totalElevationM = 0.0, @JsonKey(name: 'prisma_count') this.prismaCount = 0, @JsonKey(name: 'shard_total') this.shardTotal = 0, this.rank = 0, @JsonKey(name: 'beast_mode_unlocked') this.beastModeUnlocked = false}): super._();
  factory _LeaderboardEntry.fromJson(Map<String, dynamic> json) => _$LeaderboardEntryFromJson(json);

@override@JsonKey(name: 'user_id') final  String userId;
@override@JsonKey(name: 'display_name') final  String? displayName;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'max_speed_kmh') final  double maxSpeedKmh;
@override@JsonKey(name: 'total_distance_m') final  double totalDistanceM;
@override@JsonKey(name: 'total_elevation_m') final  double totalElevationM;
@override@JsonKey(name: 'prisma_count') final  int prismaCount;
@override@JsonKey(name: 'shard_total') final  int shardTotal;
@override@JsonKey() final  int rank;
@override@JsonKey(name: 'beast_mode_unlocked') final  bool beastModeUnlocked;

/// Create a copy of LeaderboardEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaderboardEntryCopyWith<_LeaderboardEntry> get copyWith => __$LeaderboardEntryCopyWithImpl<_LeaderboardEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaderboardEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaderboardEntry&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.maxSpeedKmh, maxSpeedKmh) || other.maxSpeedKmh == maxSpeedKmh)&&(identical(other.totalDistanceM, totalDistanceM) || other.totalDistanceM == totalDistanceM)&&(identical(other.totalElevationM, totalElevationM) || other.totalElevationM == totalElevationM)&&(identical(other.prismaCount, prismaCount) || other.prismaCount == prismaCount)&&(identical(other.shardTotal, shardTotal) || other.shardTotal == shardTotal)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.beastModeUnlocked, beastModeUnlocked) || other.beastModeUnlocked == beastModeUnlocked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,displayName,avatarUrl,maxSpeedKmh,totalDistanceM,totalElevationM,prismaCount,shardTotal,rank,beastModeUnlocked);

@override
String toString() {
  return 'LeaderboardEntry(userId: $userId, displayName: $displayName, avatarUrl: $avatarUrl, maxSpeedKmh: $maxSpeedKmh, totalDistanceM: $totalDistanceM, totalElevationM: $totalElevationM, prismaCount: $prismaCount, shardTotal: $shardTotal, rank: $rank, beastModeUnlocked: $beastModeUnlocked)';
}


}

/// @nodoc
abstract mixin class _$LeaderboardEntryCopyWith<$Res> implements $LeaderboardEntryCopyWith<$Res> {
  factory _$LeaderboardEntryCopyWith(_LeaderboardEntry value, $Res Function(_LeaderboardEntry) _then) = __$LeaderboardEntryCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'user_id') String userId,@JsonKey(name: 'display_name') String? displayName,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'max_speed_kmh') double maxSpeedKmh,@JsonKey(name: 'total_distance_m') double totalDistanceM,@JsonKey(name: 'total_elevation_m') double totalElevationM,@JsonKey(name: 'prisma_count') int prismaCount,@JsonKey(name: 'shard_total') int shardTotal, int rank,@JsonKey(name: 'beast_mode_unlocked') bool beastModeUnlocked
});




}
/// @nodoc
class __$LeaderboardEntryCopyWithImpl<$Res>
    implements _$LeaderboardEntryCopyWith<$Res> {
  __$LeaderboardEntryCopyWithImpl(this._self, this._then);

  final _LeaderboardEntry _self;
  final $Res Function(_LeaderboardEntry) _then;

/// Create a copy of LeaderboardEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? displayName = freezed,Object? avatarUrl = freezed,Object? maxSpeedKmh = null,Object? totalDistanceM = null,Object? totalElevationM = null,Object? prismaCount = null,Object? shardTotal = null,Object? rank = null,Object? beastModeUnlocked = null,}) {
  return _then(_LeaderboardEntry(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,maxSpeedKmh: null == maxSpeedKmh ? _self.maxSpeedKmh : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,totalDistanceM: null == totalDistanceM ? _self.totalDistanceM : totalDistanceM // ignore: cast_nullable_to_non_nullable
as double,totalElevationM: null == totalElevationM ? _self.totalElevationM : totalElevationM // ignore: cast_nullable_to_non_nullable
as double,prismaCount: null == prismaCount ? _self.prismaCount : prismaCount // ignore: cast_nullable_to_non_nullable
as int,shardTotal: null == shardTotal ? _self.shardTotal : shardTotal // ignore: cast_nullable_to_non_nullable
as int,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,beastModeUnlocked: null == beastModeUnlocked ? _self.beastModeUnlocked : beastModeUnlocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
