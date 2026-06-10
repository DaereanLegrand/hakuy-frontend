// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_point.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TrackPoint _$TrackPointFromJson(Map<String, dynamic> json) {
  return _TrackPoint.fromJson(json);
}

/// @nodoc
mixin _$TrackPoint {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  double get altitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'speed_kmh')
  double get speedKmh => throw _privateConstructorUsedError;
  @JsonKey(name: 'slope_pct')
  double get slopePct => throw _privateConstructorUsedError;
  double get intensity => throw _privateConstructorUsedError;
  @JsonKey(name: 'recorded_at')
  DateTime get timestamp => throw _privateConstructorUsedError;

  /// Serializes this TrackPoint to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TrackPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TrackPointCopyWith<TrackPoint> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrackPointCopyWith<$Res> {
  factory $TrackPointCopyWith(
          TrackPoint value, $Res Function(TrackPoint) then) =
      _$TrackPointCopyWithImpl<$Res, TrackPoint>;
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      double altitude,
      @JsonKey(name: 'speed_kmh') double speedKmh,
      @JsonKey(name: 'slope_pct') double slopePct,
      double intensity,
      @JsonKey(name: 'recorded_at') DateTime timestamp});
}

/// @nodoc
class _$TrackPointCopyWithImpl<$Res, $Val extends TrackPoint>
    implements $TrackPointCopyWith<$Res> {
  _$TrackPointCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TrackPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? altitude = null,
    Object? speedKmh = null,
    Object? slopePct = null,
    Object? intensity = null,
    Object? timestamp = null,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      altitude: null == altitude
          ? _value.altitude
          : altitude // ignore: cast_nullable_to_non_nullable
              as double,
      speedKmh: null == speedKmh
          ? _value.speedKmh
          : speedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      slopePct: null == slopePct
          ? _value.slopePct
          : slopePct // ignore: cast_nullable_to_non_nullable
              as double,
      intensity: null == intensity
          ? _value.intensity
          : intensity // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TrackPointImplCopyWith<$Res>
    implements $TrackPointCopyWith<$Res> {
  factory _$$TrackPointImplCopyWith(
          _$TrackPointImpl value, $Res Function(_$TrackPointImpl) then) =
      __$$TrackPointImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double latitude,
      double longitude,
      double altitude,
      @JsonKey(name: 'speed_kmh') double speedKmh,
      @JsonKey(name: 'slope_pct') double slopePct,
      double intensity,
      @JsonKey(name: 'recorded_at') DateTime timestamp});
}

/// @nodoc
class __$$TrackPointImplCopyWithImpl<$Res>
    extends _$TrackPointCopyWithImpl<$Res, _$TrackPointImpl>
    implements _$$TrackPointImplCopyWith<$Res> {
  __$$TrackPointImplCopyWithImpl(
      _$TrackPointImpl _value, $Res Function(_$TrackPointImpl) _then)
      : super(_value, _then);

  /// Create a copy of TrackPoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? altitude = null,
    Object? speedKmh = null,
    Object? slopePct = null,
    Object? intensity = null,
    Object? timestamp = null,
  }) {
    return _then(_$TrackPointImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      altitude: null == altitude
          ? _value.altitude
          : altitude // ignore: cast_nullable_to_non_nullable
              as double,
      speedKmh: null == speedKmh
          ? _value.speedKmh
          : speedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      slopePct: null == slopePct
          ? _value.slopePct
          : slopePct // ignore: cast_nullable_to_non_nullable
              as double,
      intensity: null == intensity
          ? _value.intensity
          : intensity // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TrackPointImpl implements _TrackPoint {
  const _$TrackPointImpl(
      {required this.latitude,
      required this.longitude,
      this.altitude = 0.0,
      @JsonKey(name: 'speed_kmh') required this.speedKmh,
      @JsonKey(name: 'slope_pct') required this.slopePct,
      this.intensity = 0.0,
      @JsonKey(name: 'recorded_at') required this.timestamp});

  factory _$TrackPointImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrackPointImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;
  @override
  @JsonKey()
  final double altitude;
  @override
  @JsonKey(name: 'speed_kmh')
  final double speedKmh;
  @override
  @JsonKey(name: 'slope_pct')
  final double slopePct;
  @override
  @JsonKey()
  final double intensity;
  @override
  @JsonKey(name: 'recorded_at')
  final DateTime timestamp;

  @override
  String toString() {
    return 'TrackPoint(latitude: $latitude, longitude: $longitude, altitude: $altitude, speedKmh: $speedKmh, slopePct: $slopePct, intensity: $intensity, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrackPointImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.altitude, altitude) ||
                other.altitude == altitude) &&
            (identical(other.speedKmh, speedKmh) ||
                other.speedKmh == speedKmh) &&
            (identical(other.slopePct, slopePct) ||
                other.slopePct == slopePct) &&
            (identical(other.intensity, intensity) ||
                other.intensity == intensity) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude, altitude,
      speedKmh, slopePct, intensity, timestamp);

  /// Create a copy of TrackPoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TrackPointImplCopyWith<_$TrackPointImpl> get copyWith =>
      __$$TrackPointImplCopyWithImpl<_$TrackPointImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrackPointImplToJson(
      this,
    );
  }
}

abstract class _TrackPoint implements TrackPoint {
  const factory _TrackPoint(
          {required final double latitude,
          required final double longitude,
          final double altitude,
          @JsonKey(name: 'speed_kmh') required final double speedKmh,
          @JsonKey(name: 'slope_pct') required final double slopePct,
          final double intensity,
          @JsonKey(name: 'recorded_at') required final DateTime timestamp}) =
      _$TrackPointImpl;

  factory _TrackPoint.fromJson(Map<String, dynamic> json) =
      _$TrackPointImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;
  @override
  double get altitude;
  @override
  @JsonKey(name: 'speed_kmh')
  double get speedKmh;
  @override
  @JsonKey(name: 'slope_pct')
  double get slopePct;
  @override
  double get intensity;
  @override
  @JsonKey(name: 'recorded_at')
  DateTime get timestamp;

  /// Create a copy of TrackPoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TrackPointImplCopyWith<_$TrackPointImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
