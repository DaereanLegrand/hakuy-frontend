// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_point.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrackPoint {

 double get latitude; double get longitude; double get altitude;@JsonKey(name: 'speed_kmh') double get speedKmh;@JsonKey(name: 'slope_pct') double get slopePct; double get intensity;@JsonKey(name: 'recorded_at') DateTime get timestamp;
/// Create a copy of TrackPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackPointCopyWith<TrackPoint> get copyWith => _$TrackPointCopyWithImpl<TrackPoint>(this as TrackPoint, _$identity);

  /// Serializes this TrackPoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackPoint&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.altitude, altitude) || other.altitude == altitude)&&(identical(other.speedKmh, speedKmh) || other.speedKmh == speedKmh)&&(identical(other.slopePct, slopePct) || other.slopePct == slopePct)&&(identical(other.intensity, intensity) || other.intensity == intensity)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,altitude,speedKmh,slopePct,intensity,timestamp);

@override
String toString() {
  return 'TrackPoint(latitude: $latitude, longitude: $longitude, altitude: $altitude, speedKmh: $speedKmh, slopePct: $slopePct, intensity: $intensity, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class $TrackPointCopyWith<$Res>  {
  factory $TrackPointCopyWith(TrackPoint value, $Res Function(TrackPoint) _then) = _$TrackPointCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, double altitude,@JsonKey(name: 'speed_kmh') double speedKmh,@JsonKey(name: 'slope_pct') double slopePct, double intensity,@JsonKey(name: 'recorded_at') DateTime timestamp
});




}
/// @nodoc
class _$TrackPointCopyWithImpl<$Res>
    implements $TrackPointCopyWith<$Res> {
  _$TrackPointCopyWithImpl(this._self, this._then);

  final TrackPoint _self;
  final $Res Function(TrackPoint) _then;

/// Create a copy of TrackPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? altitude = null,Object? speedKmh = null,Object? slopePct = null,Object? intensity = null,Object? timestamp = null,}) {
  return _then(_self.copyWith(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,altitude: null == altitude ? _self.altitude : altitude // ignore: cast_nullable_to_non_nullable
as double,speedKmh: null == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double,slopePct: null == slopePct ? _self.slopePct : slopePct // ignore: cast_nullable_to_non_nullable
as double,intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackPoint].
extension TrackPointPatterns on TrackPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackPoint value)  $default,){
final _that = this;
switch (_that) {
case _TrackPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackPoint value)?  $default,){
final _that = this;
switch (_that) {
case _TrackPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude,  double altitude, @JsonKey(name: 'speed_kmh')  double speedKmh, @JsonKey(name: 'slope_pct')  double slopePct,  double intensity, @JsonKey(name: 'recorded_at')  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackPoint() when $default != null:
return $default(_that.latitude,_that.longitude,_that.altitude,_that.speedKmh,_that.slopePct,_that.intensity,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude,  double altitude, @JsonKey(name: 'speed_kmh')  double speedKmh, @JsonKey(name: 'slope_pct')  double slopePct,  double intensity, @JsonKey(name: 'recorded_at')  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _TrackPoint():
return $default(_that.latitude,_that.longitude,_that.altitude,_that.speedKmh,_that.slopePct,_that.intensity,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude,  double altitude, @JsonKey(name: 'speed_kmh')  double speedKmh, @JsonKey(name: 'slope_pct')  double slopePct,  double intensity, @JsonKey(name: 'recorded_at')  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _TrackPoint() when $default != null:
return $default(_that.latitude,_that.longitude,_that.altitude,_that.speedKmh,_that.slopePct,_that.intensity,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackPoint implements TrackPoint {
  const _TrackPoint({required this.latitude, required this.longitude, this.altitude = 0.0, @JsonKey(name: 'speed_kmh') required this.speedKmh, @JsonKey(name: 'slope_pct') required this.slopePct, this.intensity = 0.0, @JsonKey(name: 'recorded_at') required this.timestamp});
  factory _TrackPoint.fromJson(Map<String, dynamic> json) => _$TrackPointFromJson(json);

@override final  double latitude;
@override final  double longitude;
@override@JsonKey() final  double altitude;
@override@JsonKey(name: 'speed_kmh') final  double speedKmh;
@override@JsonKey(name: 'slope_pct') final  double slopePct;
@override@JsonKey() final  double intensity;
@override@JsonKey(name: 'recorded_at') final  DateTime timestamp;

/// Create a copy of TrackPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackPointCopyWith<_TrackPoint> get copyWith => __$TrackPointCopyWithImpl<_TrackPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackPointToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackPoint&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.altitude, altitude) || other.altitude == altitude)&&(identical(other.speedKmh, speedKmh) || other.speedKmh == speedKmh)&&(identical(other.slopePct, slopePct) || other.slopePct == slopePct)&&(identical(other.intensity, intensity) || other.intensity == intensity)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,latitude,longitude,altitude,speedKmh,slopePct,intensity,timestamp);

@override
String toString() {
  return 'TrackPoint(latitude: $latitude, longitude: $longitude, altitude: $altitude, speedKmh: $speedKmh, slopePct: $slopePct, intensity: $intensity, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$TrackPointCopyWith<$Res> implements $TrackPointCopyWith<$Res> {
  factory _$TrackPointCopyWith(_TrackPoint value, $Res Function(_TrackPoint) _then) = __$TrackPointCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, double altitude,@JsonKey(name: 'speed_kmh') double speedKmh,@JsonKey(name: 'slope_pct') double slopePct, double intensity,@JsonKey(name: 'recorded_at') DateTime timestamp
});




}
/// @nodoc
class __$TrackPointCopyWithImpl<$Res>
    implements _$TrackPointCopyWith<$Res> {
  __$TrackPointCopyWithImpl(this._self, this._then);

  final _TrackPoint _self;
  final $Res Function(_TrackPoint) _then;

/// Create a copy of TrackPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? altitude = null,Object? speedKmh = null,Object? slopePct = null,Object? intensity = null,Object? timestamp = null,}) {
  return _then(_TrackPoint(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,altitude: null == altitude ? _self.altitude : altitude // ignore: cast_nullable_to_non_nullable
as double,speedKmh: null == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double,slopePct: null == slopePct ? _self.slopePct : slopePct // ignore: cast_nullable_to_non_nullable
as double,intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
