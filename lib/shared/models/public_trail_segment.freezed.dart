// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_trail_segment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PublicTrailSegment {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'ride_id')
  String get rideId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseGeography)
  LatLng get point => throw _privateConstructorUsedError;
  @JsonKey(name: 'speed_kmh')
  double get speedKmh => throw _privateConstructorUsedError;
  @JsonKey(name: 'slope_pct')
  double get slopePct => throw _privateConstructorUsedError;
  double get intensity => throw _privateConstructorUsedError;

  /// Create a copy of PublicTrailSegment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PublicTrailSegmentCopyWith<PublicTrailSegment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PublicTrailSegmentCopyWith<$Res> {
  factory $PublicTrailSegmentCopyWith(
          PublicTrailSegment value, $Res Function(PublicTrailSegment) then) =
      _$PublicTrailSegmentCopyWithImpl<$Res, PublicTrailSegment>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'ride_id') String rideId,
      @JsonKey(fromJson: _parseGeography) LatLng point,
      @JsonKey(name: 'speed_kmh') double speedKmh,
      @JsonKey(name: 'slope_pct') double slopePct,
      double intensity});
}

/// @nodoc
class _$PublicTrailSegmentCopyWithImpl<$Res, $Val extends PublicTrailSegment>
    implements $PublicTrailSegmentCopyWith<$Res> {
  _$PublicTrailSegmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PublicTrailSegment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? rideId = null,
    Object? point = null,
    Object? speedKmh = null,
    Object? slopePct = null,
    Object? intensity = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      rideId: null == rideId
          ? _value.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String,
      point: null == point
          ? _value.point
          : point // ignore: cast_nullable_to_non_nullable
              as LatLng,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PublicTrailSegmentImplCopyWith<$Res>
    implements $PublicTrailSegmentCopyWith<$Res> {
  factory _$$PublicTrailSegmentImplCopyWith(_$PublicTrailSegmentImpl value,
          $Res Function(_$PublicTrailSegmentImpl) then) =
      __$$PublicTrailSegmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'ride_id') String rideId,
      @JsonKey(fromJson: _parseGeography) LatLng point,
      @JsonKey(name: 'speed_kmh') double speedKmh,
      @JsonKey(name: 'slope_pct') double slopePct,
      double intensity});
}

/// @nodoc
class __$$PublicTrailSegmentImplCopyWithImpl<$Res>
    extends _$PublicTrailSegmentCopyWithImpl<$Res, _$PublicTrailSegmentImpl>
    implements _$$PublicTrailSegmentImplCopyWith<$Res> {
  __$$PublicTrailSegmentImplCopyWithImpl(_$PublicTrailSegmentImpl _value,
      $Res Function(_$PublicTrailSegmentImpl) _then)
      : super(_value, _then);

  /// Create a copy of PublicTrailSegment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? rideId = null,
    Object? point = null,
    Object? speedKmh = null,
    Object? slopePct = null,
    Object? intensity = null,
  }) {
    return _then(_$PublicTrailSegmentImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      rideId: null == rideId
          ? _value.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String,
      point: null == point
          ? _value.point
          : point // ignore: cast_nullable_to_non_nullable
              as LatLng,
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
    ));
  }
}

/// @nodoc

class _$PublicTrailSegmentImpl implements _PublicTrailSegment {
  const _$PublicTrailSegmentImpl(
      {required this.id,
      @JsonKey(name: 'ride_id') required this.rideId,
      @JsonKey(fromJson: _parseGeography) required this.point,
      @JsonKey(name: 'speed_kmh') this.speedKmh = 0.0,
      @JsonKey(name: 'slope_pct') this.slopePct = 0.0,
      this.intensity = 0.0});

  @override
  final String id;
  @override
  @JsonKey(name: 'ride_id')
  final String rideId;
  @override
  @JsonKey(fromJson: _parseGeography)
  final LatLng point;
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
  String toString() {
    return 'PublicTrailSegment(id: $id, rideId: $rideId, point: $point, speedKmh: $speedKmh, slopePct: $slopePct, intensity: $intensity)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PublicTrailSegmentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.rideId, rideId) || other.rideId == rideId) &&
            (identical(other.point, point) || other.point == point) &&
            (identical(other.speedKmh, speedKmh) ||
                other.speedKmh == speedKmh) &&
            (identical(other.slopePct, slopePct) ||
                other.slopePct == slopePct) &&
            (identical(other.intensity, intensity) ||
                other.intensity == intensity));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, rideId, point, speedKmh, slopePct, intensity);

  /// Create a copy of PublicTrailSegment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PublicTrailSegmentImplCopyWith<_$PublicTrailSegmentImpl> get copyWith =>
      __$$PublicTrailSegmentImplCopyWithImpl<_$PublicTrailSegmentImpl>(
          this, _$identity);
}

abstract class _PublicTrailSegment implements PublicTrailSegment {
  const factory _PublicTrailSegment(
      {required final String id,
      @JsonKey(name: 'ride_id') required final String rideId,
      @JsonKey(fromJson: _parseGeography) required final LatLng point,
      @JsonKey(name: 'speed_kmh') final double speedKmh,
      @JsonKey(name: 'slope_pct') final double slopePct,
      final double intensity}) = _$PublicTrailSegmentImpl;

  @override
  String get id;
  @override
  @JsonKey(name: 'ride_id')
  String get rideId;
  @override
  @JsonKey(fromJson: _parseGeography)
  LatLng get point;
  @override
  @JsonKey(name: 'speed_kmh')
  double get speedKmh;
  @override
  @JsonKey(name: 'slope_pct')
  double get slopePct;
  @override
  double get intensity;

  /// Create a copy of PublicTrailSegment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PublicTrailSegmentImplCopyWith<_$PublicTrailSegmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
