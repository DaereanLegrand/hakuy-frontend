// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ride_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RideSummary _$RideSummaryFromJson(Map<String, dynamic> json) {
  return _RideSummary.fromJson(json);
}

/// @nodoc
mixin _$RideSummary {
  String get rideId => throw _privateConstructorUsedError;
  double get distanceMeters => throw _privateConstructorUsedError;
  int get durationSeconds => throw _privateConstructorUsedError;
  double get avgSpeedKmh => throw _privateConstructorUsedError;
  double get maxSpeedKmh => throw _privateConstructorUsedError;
  double get elevationGainM => throw _privateConstructorUsedError;
  bool get beastModeTriggered => throw _privateConstructorUsedError;
  DateTime get startedAt => throw _privateConstructorUsedError;
  DateTime get endedAt => throw _privateConstructorUsedError;
  List<TrackPoint> get points => throw _privateConstructorUsedError;

  /// Serializes this RideSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RideSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RideSummaryCopyWith<RideSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RideSummaryCopyWith<$Res> {
  factory $RideSummaryCopyWith(
          RideSummary value, $Res Function(RideSummary) then) =
      _$RideSummaryCopyWithImpl<$Res, RideSummary>;
  @useResult
  $Res call(
      {String rideId,
      double distanceMeters,
      int durationSeconds,
      double avgSpeedKmh,
      double maxSpeedKmh,
      double elevationGainM,
      bool beastModeTriggered,
      DateTime startedAt,
      DateTime endedAt,
      List<TrackPoint> points});
}

/// @nodoc
class _$RideSummaryCopyWithImpl<$Res, $Val extends RideSummary>
    implements $RideSummaryCopyWith<$Res> {
  _$RideSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RideSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rideId = null,
    Object? distanceMeters = null,
    Object? durationSeconds = null,
    Object? avgSpeedKmh = null,
    Object? maxSpeedKmh = null,
    Object? elevationGainM = null,
    Object? beastModeTriggered = null,
    Object? startedAt = null,
    Object? endedAt = null,
    Object? points = null,
  }) {
    return _then(_value.copyWith(
      rideId: null == rideId
          ? _value.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String,
      distanceMeters: null == distanceMeters
          ? _value.distanceMeters
          : distanceMeters // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      avgSpeedKmh: null == avgSpeedKmh
          ? _value.avgSpeedKmh
          : avgSpeedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      maxSpeedKmh: null == maxSpeedKmh
          ? _value.maxSpeedKmh
          : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      elevationGainM: null == elevationGainM
          ? _value.elevationGainM
          : elevationGainM // ignore: cast_nullable_to_non_nullable
              as double,
      beastModeTriggered: null == beastModeTriggered
          ? _value.beastModeTriggered
          : beastModeTriggered // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: null == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endedAt: null == endedAt
          ? _value.endedAt
          : endedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      points: null == points
          ? _value.points
          : points // ignore: cast_nullable_to_non_nullable
              as List<TrackPoint>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RideSummaryImplCopyWith<$Res>
    implements $RideSummaryCopyWith<$Res> {
  factory _$$RideSummaryImplCopyWith(
          _$RideSummaryImpl value, $Res Function(_$RideSummaryImpl) then) =
      __$$RideSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String rideId,
      double distanceMeters,
      int durationSeconds,
      double avgSpeedKmh,
      double maxSpeedKmh,
      double elevationGainM,
      bool beastModeTriggered,
      DateTime startedAt,
      DateTime endedAt,
      List<TrackPoint> points});
}

/// @nodoc
class __$$RideSummaryImplCopyWithImpl<$Res>
    extends _$RideSummaryCopyWithImpl<$Res, _$RideSummaryImpl>
    implements _$$RideSummaryImplCopyWith<$Res> {
  __$$RideSummaryImplCopyWithImpl(
      _$RideSummaryImpl _value, $Res Function(_$RideSummaryImpl) _then)
      : super(_value, _then);

  /// Create a copy of RideSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rideId = null,
    Object? distanceMeters = null,
    Object? durationSeconds = null,
    Object? avgSpeedKmh = null,
    Object? maxSpeedKmh = null,
    Object? elevationGainM = null,
    Object? beastModeTriggered = null,
    Object? startedAt = null,
    Object? endedAt = null,
    Object? points = null,
  }) {
    return _then(_$RideSummaryImpl(
      rideId: null == rideId
          ? _value.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String,
      distanceMeters: null == distanceMeters
          ? _value.distanceMeters
          : distanceMeters // ignore: cast_nullable_to_non_nullable
              as double,
      durationSeconds: null == durationSeconds
          ? _value.durationSeconds
          : durationSeconds // ignore: cast_nullable_to_non_nullable
              as int,
      avgSpeedKmh: null == avgSpeedKmh
          ? _value.avgSpeedKmh
          : avgSpeedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      maxSpeedKmh: null == maxSpeedKmh
          ? _value.maxSpeedKmh
          : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      elevationGainM: null == elevationGainM
          ? _value.elevationGainM
          : elevationGainM // ignore: cast_nullable_to_non_nullable
              as double,
      beastModeTriggered: null == beastModeTriggered
          ? _value.beastModeTriggered
          : beastModeTriggered // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: null == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endedAt: null == endedAt
          ? _value.endedAt
          : endedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      points: null == points
          ? _value._points
          : points // ignore: cast_nullable_to_non_nullable
              as List<TrackPoint>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RideSummaryImpl implements _RideSummary {
  const _$RideSummaryImpl(
      {this.rideId = '',
      required this.distanceMeters,
      required this.durationSeconds,
      required this.avgSpeedKmh,
      required this.maxSpeedKmh,
      required this.elevationGainM,
      required this.beastModeTriggered,
      required this.startedAt,
      required this.endedAt,
      required final List<TrackPoint> points})
      : _points = points;

  factory _$RideSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$RideSummaryImplFromJson(json);

  @override
  @JsonKey()
  final String rideId;
  @override
  final double distanceMeters;
  @override
  final int durationSeconds;
  @override
  final double avgSpeedKmh;
  @override
  final double maxSpeedKmh;
  @override
  final double elevationGainM;
  @override
  final bool beastModeTriggered;
  @override
  final DateTime startedAt;
  @override
  final DateTime endedAt;
  final List<TrackPoint> _points;
  @override
  List<TrackPoint> get points {
    if (_points is EqualUnmodifiableListView) return _points;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_points);
  }

  @override
  String toString() {
    return 'RideSummary(rideId: $rideId, distanceMeters: $distanceMeters, durationSeconds: $durationSeconds, avgSpeedKmh: $avgSpeedKmh, maxSpeedKmh: $maxSpeedKmh, elevationGainM: $elevationGainM, beastModeTriggered: $beastModeTriggered, startedAt: $startedAt, endedAt: $endedAt, points: $points)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RideSummaryImpl &&
            (identical(other.rideId, rideId) || other.rideId == rideId) &&
            (identical(other.distanceMeters, distanceMeters) ||
                other.distanceMeters == distanceMeters) &&
            (identical(other.durationSeconds, durationSeconds) ||
                other.durationSeconds == durationSeconds) &&
            (identical(other.avgSpeedKmh, avgSpeedKmh) ||
                other.avgSpeedKmh == avgSpeedKmh) &&
            (identical(other.maxSpeedKmh, maxSpeedKmh) ||
                other.maxSpeedKmh == maxSpeedKmh) &&
            (identical(other.elevationGainM, elevationGainM) ||
                other.elevationGainM == elevationGainM) &&
            (identical(other.beastModeTriggered, beastModeTriggered) ||
                other.beastModeTriggered == beastModeTriggered) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.endedAt, endedAt) || other.endedAt == endedAt) &&
            const DeepCollectionEquality().equals(other._points, _points));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      rideId,
      distanceMeters,
      durationSeconds,
      avgSpeedKmh,
      maxSpeedKmh,
      elevationGainM,
      beastModeTriggered,
      startedAt,
      endedAt,
      const DeepCollectionEquality().hash(_points));

  /// Create a copy of RideSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RideSummaryImplCopyWith<_$RideSummaryImpl> get copyWith =>
      __$$RideSummaryImplCopyWithImpl<_$RideSummaryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RideSummaryImplToJson(
      this,
    );
  }
}

abstract class _RideSummary implements RideSummary {
  const factory _RideSummary(
      {final String rideId,
      required final double distanceMeters,
      required final int durationSeconds,
      required final double avgSpeedKmh,
      required final double maxSpeedKmh,
      required final double elevationGainM,
      required final bool beastModeTriggered,
      required final DateTime startedAt,
      required final DateTime endedAt,
      required final List<TrackPoint> points}) = _$RideSummaryImpl;

  factory _RideSummary.fromJson(Map<String, dynamic> json) =
      _$RideSummaryImpl.fromJson;

  @override
  String get rideId;
  @override
  double get distanceMeters;
  @override
  int get durationSeconds;
  @override
  double get avgSpeedKmh;
  @override
  double get maxSpeedKmh;
  @override
  double get elevationGainM;
  @override
  bool get beastModeTriggered;
  @override
  DateTime get startedAt;
  @override
  DateTime get endedAt;
  @override
  List<TrackPoint> get points;

  /// Create a copy of RideSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RideSummaryImplCopyWith<_$RideSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
