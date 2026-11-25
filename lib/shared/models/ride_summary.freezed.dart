// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ride_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RideSummary {

 String get rideId; double get distanceMeters; int get durationSeconds; double get avgSpeedKmh; double get maxSpeedKmh; double get elevationGainM; bool get beastModeTriggered; DateTime get startedAt; DateTime get endedAt; List<TrackPoint> get points;
/// Create a copy of RideSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RideSummaryCopyWith<RideSummary> get copyWith => _$RideSummaryCopyWithImpl<RideSummary>(this as RideSummary, _$identity);

  /// Serializes this RideSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RideSummary&&(identical(other.rideId, rideId) || other.rideId == rideId)&&(identical(other.distanceMeters, distanceMeters) || other.distanceMeters == distanceMeters)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.avgSpeedKmh, avgSpeedKmh) || other.avgSpeedKmh == avgSpeedKmh)&&(identical(other.maxSpeedKmh, maxSpeedKmh) || other.maxSpeedKmh == maxSpeedKmh)&&(identical(other.elevationGainM, elevationGainM) || other.elevationGainM == elevationGainM)&&(identical(other.beastModeTriggered, beastModeTriggered) || other.beastModeTriggered == beastModeTriggered)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&const DeepCollectionEquality().equals(other.points, points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rideId,distanceMeters,durationSeconds,avgSpeedKmh,maxSpeedKmh,elevationGainM,beastModeTriggered,startedAt,endedAt,const DeepCollectionEquality().hash(points));

@override
String toString() {
  return 'RideSummary(rideId: $rideId, distanceMeters: $distanceMeters, durationSeconds: $durationSeconds, avgSpeedKmh: $avgSpeedKmh, maxSpeedKmh: $maxSpeedKmh, elevationGainM: $elevationGainM, beastModeTriggered: $beastModeTriggered, startedAt: $startedAt, endedAt: $endedAt, points: $points)';
}


}

/// @nodoc
abstract mixin class $RideSummaryCopyWith<$Res>  {
  factory $RideSummaryCopyWith(RideSummary value, $Res Function(RideSummary) _then) = _$RideSummaryCopyWithImpl;
@useResult
$Res call({
 String rideId, double distanceMeters, int durationSeconds, double avgSpeedKmh, double maxSpeedKmh, double elevationGainM, bool beastModeTriggered, DateTime startedAt, DateTime endedAt, List<TrackPoint> points
});




}
/// @nodoc
class _$RideSummaryCopyWithImpl<$Res>
    implements $RideSummaryCopyWith<$Res> {
  _$RideSummaryCopyWithImpl(this._self, this._then);

  final RideSummary _self;
  final $Res Function(RideSummary) _then;

/// Create a copy of RideSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rideId = null,Object? distanceMeters = null,Object? durationSeconds = null,Object? avgSpeedKmh = null,Object? maxSpeedKmh = null,Object? elevationGainM = null,Object? beastModeTriggered = null,Object? startedAt = null,Object? endedAt = null,Object? points = null,}) {
  return _then(_self.copyWith(
rideId: null == rideId ? _self.rideId : rideId // ignore: cast_nullable_to_non_nullable
as String,distanceMeters: null == distanceMeters ? _self.distanceMeters : distanceMeters // ignore: cast_nullable_to_non_nullable
as double,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,avgSpeedKmh: null == avgSpeedKmh ? _self.avgSpeedKmh : avgSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,maxSpeedKmh: null == maxSpeedKmh ? _self.maxSpeedKmh : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,elevationGainM: null == elevationGainM ? _self.elevationGainM : elevationGainM // ignore: cast_nullable_to_non_nullable
as double,beastModeTriggered: null == beastModeTriggered ? _self.beastModeTriggered : beastModeTriggered // ignore: cast_nullable_to_non_nullable
as bool,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: null == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as List<TrackPoint>,
  ));
}

}


/// Adds pattern-matching-related methods to [RideSummary].
extension RideSummaryPatterns on RideSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RideSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RideSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RideSummary value)  $default,){
final _that = this;
switch (_that) {
case _RideSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RideSummary value)?  $default,){
final _that = this;
switch (_that) {
case _RideSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String rideId,  double distanceMeters,  int durationSeconds,  double avgSpeedKmh,  double maxSpeedKmh,  double elevationGainM,  bool beastModeTriggered,  DateTime startedAt,  DateTime endedAt,  List<TrackPoint> points)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RideSummary() when $default != null:
return $default(_that.rideId,_that.distanceMeters,_that.durationSeconds,_that.avgSpeedKmh,_that.maxSpeedKmh,_that.elevationGainM,_that.beastModeTriggered,_that.startedAt,_that.endedAt,_that.points);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String rideId,  double distanceMeters,  int durationSeconds,  double avgSpeedKmh,  double maxSpeedKmh,  double elevationGainM,  bool beastModeTriggered,  DateTime startedAt,  DateTime endedAt,  List<TrackPoint> points)  $default,) {final _that = this;
switch (_that) {
case _RideSummary():
return $default(_that.rideId,_that.distanceMeters,_that.durationSeconds,_that.avgSpeedKmh,_that.maxSpeedKmh,_that.elevationGainM,_that.beastModeTriggered,_that.startedAt,_that.endedAt,_that.points);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String rideId,  double distanceMeters,  int durationSeconds,  double avgSpeedKmh,  double maxSpeedKmh,  double elevationGainM,  bool beastModeTriggered,  DateTime startedAt,  DateTime endedAt,  List<TrackPoint> points)?  $default,) {final _that = this;
switch (_that) {
case _RideSummary() when $default != null:
return $default(_that.rideId,_that.distanceMeters,_that.durationSeconds,_that.avgSpeedKmh,_that.maxSpeedKmh,_that.elevationGainM,_that.beastModeTriggered,_that.startedAt,_that.endedAt,_that.points);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RideSummary implements RideSummary {
  const _RideSummary({this.rideId = '', required this.distanceMeters, required this.durationSeconds, required this.avgSpeedKmh, required this.maxSpeedKmh, required this.elevationGainM, required this.beastModeTriggered, required this.startedAt, required this.endedAt, required final  List<TrackPoint> points}): _points = points;
  factory _RideSummary.fromJson(Map<String, dynamic> json) => _$RideSummaryFromJson(json);

@override@JsonKey() final  String rideId;
@override final  double distanceMeters;
@override final  int durationSeconds;
@override final  double avgSpeedKmh;
@override final  double maxSpeedKmh;
@override final  double elevationGainM;
@override final  bool beastModeTriggered;
@override final  DateTime startedAt;
@override final  DateTime endedAt;
 final  List<TrackPoint> _points;
@override List<TrackPoint> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}


/// Create a copy of RideSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RideSummaryCopyWith<_RideSummary> get copyWith => __$RideSummaryCopyWithImpl<_RideSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RideSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RideSummary&&(identical(other.rideId, rideId) || other.rideId == rideId)&&(identical(other.distanceMeters, distanceMeters) || other.distanceMeters == distanceMeters)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.avgSpeedKmh, avgSpeedKmh) || other.avgSpeedKmh == avgSpeedKmh)&&(identical(other.maxSpeedKmh, maxSpeedKmh) || other.maxSpeedKmh == maxSpeedKmh)&&(identical(other.elevationGainM, elevationGainM) || other.elevationGainM == elevationGainM)&&(identical(other.beastModeTriggered, beastModeTriggered) || other.beastModeTriggered == beastModeTriggered)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&const DeepCollectionEquality().equals(other._points, _points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rideId,distanceMeters,durationSeconds,avgSpeedKmh,maxSpeedKmh,elevationGainM,beastModeTriggered,startedAt,endedAt,const DeepCollectionEquality().hash(_points));

@override
String toString() {
  return 'RideSummary(rideId: $rideId, distanceMeters: $distanceMeters, durationSeconds: $durationSeconds, avgSpeedKmh: $avgSpeedKmh, maxSpeedKmh: $maxSpeedKmh, elevationGainM: $elevationGainM, beastModeTriggered: $beastModeTriggered, startedAt: $startedAt, endedAt: $endedAt, points: $points)';
}


}

/// @nodoc
abstract mixin class _$RideSummaryCopyWith<$Res> implements $RideSummaryCopyWith<$Res> {
  factory _$RideSummaryCopyWith(_RideSummary value, $Res Function(_RideSummary) _then) = __$RideSummaryCopyWithImpl;
@override @useResult
$Res call({
 String rideId, double distanceMeters, int durationSeconds, double avgSpeedKmh, double maxSpeedKmh, double elevationGainM, bool beastModeTriggered, DateTime startedAt, DateTime endedAt, List<TrackPoint> points
});




}
/// @nodoc
class __$RideSummaryCopyWithImpl<$Res>
    implements _$RideSummaryCopyWith<$Res> {
  __$RideSummaryCopyWithImpl(this._self, this._then);

  final _RideSummary _self;
  final $Res Function(_RideSummary) _then;

/// Create a copy of RideSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rideId = null,Object? distanceMeters = null,Object? durationSeconds = null,Object? avgSpeedKmh = null,Object? maxSpeedKmh = null,Object? elevationGainM = null,Object? beastModeTriggered = null,Object? startedAt = null,Object? endedAt = null,Object? points = null,}) {
  return _then(_RideSummary(
rideId: null == rideId ? _self.rideId : rideId // ignore: cast_nullable_to_non_nullable
as String,distanceMeters: null == distanceMeters ? _self.distanceMeters : distanceMeters // ignore: cast_nullable_to_non_nullable
as double,durationSeconds: null == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int,avgSpeedKmh: null == avgSpeedKmh ? _self.avgSpeedKmh : avgSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,maxSpeedKmh: null == maxSpeedKmh ? _self.maxSpeedKmh : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,elevationGainM: null == elevationGainM ? _self.elevationGainM : elevationGainM // ignore: cast_nullable_to_non_nullable
as double,beastModeTriggered: null == beastModeTriggered ? _self.beastModeTriggered : beastModeTriggered // ignore: cast_nullable_to_non_nullable
as bool,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: null == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime,points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<TrackPoint>,
  ));
}


}

// dart format on
