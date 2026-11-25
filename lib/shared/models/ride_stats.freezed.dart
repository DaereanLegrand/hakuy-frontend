// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ride_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RideStats {

 int get totalRides; double get totalDistanceM;
/// Create a copy of RideStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RideStatsCopyWith<RideStats> get copyWith => _$RideStatsCopyWithImpl<RideStats>(this as RideStats, _$identity);

  /// Serializes this RideStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RideStats&&(identical(other.totalRides, totalRides) || other.totalRides == totalRides)&&(identical(other.totalDistanceM, totalDistanceM) || other.totalDistanceM == totalDistanceM));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalRides,totalDistanceM);

@override
String toString() {
  return 'RideStats(totalRides: $totalRides, totalDistanceM: $totalDistanceM)';
}


}

/// @nodoc
abstract mixin class $RideStatsCopyWith<$Res>  {
  factory $RideStatsCopyWith(RideStats value, $Res Function(RideStats) _then) = _$RideStatsCopyWithImpl;
@useResult
$Res call({
 int totalRides, double totalDistanceM
});




}
/// @nodoc
class _$RideStatsCopyWithImpl<$Res>
    implements $RideStatsCopyWith<$Res> {
  _$RideStatsCopyWithImpl(this._self, this._then);

  final RideStats _self;
  final $Res Function(RideStats) _then;

/// Create a copy of RideStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalRides = null,Object? totalDistanceM = null,}) {
  return _then(_self.copyWith(
totalRides: null == totalRides ? _self.totalRides : totalRides // ignore: cast_nullable_to_non_nullable
as int,totalDistanceM: null == totalDistanceM ? _self.totalDistanceM : totalDistanceM // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RideStats].
extension RideStatsPatterns on RideStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RideStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RideStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RideStats value)  $default,){
final _that = this;
switch (_that) {
case _RideStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RideStats value)?  $default,){
final _that = this;
switch (_that) {
case _RideStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalRides,  double totalDistanceM)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RideStats() when $default != null:
return $default(_that.totalRides,_that.totalDistanceM);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalRides,  double totalDistanceM)  $default,) {final _that = this;
switch (_that) {
case _RideStats():
return $default(_that.totalRides,_that.totalDistanceM);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalRides,  double totalDistanceM)?  $default,) {final _that = this;
switch (_that) {
case _RideStats() when $default != null:
return $default(_that.totalRides,_that.totalDistanceM);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RideStats implements RideStats {
  const _RideStats({this.totalRides = 0, this.totalDistanceM = 0.0});
  factory _RideStats.fromJson(Map<String, dynamic> json) => _$RideStatsFromJson(json);

@override@JsonKey() final  int totalRides;
@override@JsonKey() final  double totalDistanceM;

/// Create a copy of RideStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RideStatsCopyWith<_RideStats> get copyWith => __$RideStatsCopyWithImpl<_RideStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RideStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RideStats&&(identical(other.totalRides, totalRides) || other.totalRides == totalRides)&&(identical(other.totalDistanceM, totalDistanceM) || other.totalDistanceM == totalDistanceM));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalRides,totalDistanceM);

@override
String toString() {
  return 'RideStats(totalRides: $totalRides, totalDistanceM: $totalDistanceM)';
}


}

/// @nodoc
abstract mixin class _$RideStatsCopyWith<$Res> implements $RideStatsCopyWith<$Res> {
  factory _$RideStatsCopyWith(_RideStats value, $Res Function(_RideStats) _then) = __$RideStatsCopyWithImpl;
@override @useResult
$Res call({
 int totalRides, double totalDistanceM
});




}
/// @nodoc
class __$RideStatsCopyWithImpl<$Res>
    implements _$RideStatsCopyWith<$Res> {
  __$RideStatsCopyWithImpl(this._self, this._then);

  final _RideStats _self;
  final $Res Function(_RideStats) _then;

/// Create a copy of RideStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalRides = null,Object? totalDistanceM = null,}) {
  return _then(_RideStats(
totalRides: null == totalRides ? _self.totalRides : totalRides // ignore: cast_nullable_to_non_nullable
as int,totalDistanceM: null == totalDistanceM ? _self.totalDistanceM : totalDistanceM // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
