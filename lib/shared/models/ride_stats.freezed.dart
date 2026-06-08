// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ride_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RideStats _$RideStatsFromJson(Map<String, dynamic> json) {
  return _RideStats.fromJson(json);
}

/// @nodoc
mixin _$RideStats {
  int get totalRides => throw _privateConstructorUsedError;
  double get totalDistanceM => throw _privateConstructorUsedError;

  /// Serializes this RideStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RideStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RideStatsCopyWith<RideStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RideStatsCopyWith<$Res> {
  factory $RideStatsCopyWith(RideStats value, $Res Function(RideStats) then) =
      _$RideStatsCopyWithImpl<$Res, RideStats>;
  @useResult
  $Res call({int totalRides, double totalDistanceM});
}

/// @nodoc
class _$RideStatsCopyWithImpl<$Res, $Val extends RideStats>
    implements $RideStatsCopyWith<$Res> {
  _$RideStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RideStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalRides = null,
    Object? totalDistanceM = null,
  }) {
    return _then(_value.copyWith(
      totalRides: null == totalRides
          ? _value.totalRides
          : totalRides // ignore: cast_nullable_to_non_nullable
              as int,
      totalDistanceM: null == totalDistanceM
          ? _value.totalDistanceM
          : totalDistanceM // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RideStatsImplCopyWith<$Res>
    implements $RideStatsCopyWith<$Res> {
  factory _$$RideStatsImplCopyWith(
          _$RideStatsImpl value, $Res Function(_$RideStatsImpl) then) =
      __$$RideStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int totalRides, double totalDistanceM});
}

/// @nodoc
class __$$RideStatsImplCopyWithImpl<$Res>
    extends _$RideStatsCopyWithImpl<$Res, _$RideStatsImpl>
    implements _$$RideStatsImplCopyWith<$Res> {
  __$$RideStatsImplCopyWithImpl(
      _$RideStatsImpl _value, $Res Function(_$RideStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of RideStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalRides = null,
    Object? totalDistanceM = null,
  }) {
    return _then(_$RideStatsImpl(
      totalRides: null == totalRides
          ? _value.totalRides
          : totalRides // ignore: cast_nullable_to_non_nullable
              as int,
      totalDistanceM: null == totalDistanceM
          ? _value.totalDistanceM
          : totalDistanceM // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RideStatsImpl implements _RideStats {
  const _$RideStatsImpl({this.totalRides = 0, this.totalDistanceM = 0.0});

  factory _$RideStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$RideStatsImplFromJson(json);

  @override
  @JsonKey()
  final int totalRides;
  @override
  @JsonKey()
  final double totalDistanceM;

  @override
  String toString() {
    return 'RideStats(totalRides: $totalRides, totalDistanceM: $totalDistanceM)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RideStatsImpl &&
            (identical(other.totalRides, totalRides) ||
                other.totalRides == totalRides) &&
            (identical(other.totalDistanceM, totalDistanceM) ||
                other.totalDistanceM == totalDistanceM));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalRides, totalDistanceM);

  /// Create a copy of RideStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RideStatsImplCopyWith<_$RideStatsImpl> get copyWith =>
      __$$RideStatsImplCopyWithImpl<_$RideStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RideStatsImplToJson(
      this,
    );
  }
}

abstract class _RideStats implements RideStats {
  const factory _RideStats(
      {final int totalRides, final double totalDistanceM}) = _$RideStatsImpl;

  factory _RideStats.fromJson(Map<String, dynamic> json) =
      _$RideStatsImpl.fromJson;

  @override
  int get totalRides;
  @override
  double get totalDistanceM;

  /// Create a copy of RideStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RideStatsImplCopyWith<_$RideStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
