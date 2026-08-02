// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_trail_segment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublicTrailSegment {
  String get id;
  @JsonKey(name: 'ride_id')
  String get rideId;
  @JsonKey(fromJson: _parseGeography)
  LatLng? get point;
  @JsonKey(name: 'speed_kmh')
  double get speedKmh;
  @JsonKey(name: 'slope_pct')
  double get slopePct;
  double get intensity;

  /// Create a copy of PublicTrailSegment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublicTrailSegmentCopyWith<PublicTrailSegment> get copyWith =>
      _$PublicTrailSegmentCopyWithImpl<PublicTrailSegment>(
          this as PublicTrailSegment, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublicTrailSegment &&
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

  @override
  String toString() {
    return 'PublicTrailSegment(id: $id, rideId: $rideId, point: $point, speedKmh: $speedKmh, slopePct: $slopePct, intensity: $intensity)';
  }
}

/// @nodoc
abstract mixin class $PublicTrailSegmentCopyWith<$Res> {
  factory $PublicTrailSegmentCopyWith(
          PublicTrailSegment value, $Res Function(PublicTrailSegment) _then) =
      _$PublicTrailSegmentCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'ride_id') String rideId,
      @JsonKey(fromJson: _parseGeography) LatLng? point,
      @JsonKey(name: 'speed_kmh') double speedKmh,
      @JsonKey(name: 'slope_pct') double slopePct,
      double intensity});
}

/// @nodoc
class _$PublicTrailSegmentCopyWithImpl<$Res>
    implements $PublicTrailSegmentCopyWith<$Res> {
  _$PublicTrailSegmentCopyWithImpl(this._self, this._then);

  final PublicTrailSegment _self;
  final $Res Function(PublicTrailSegment) _then;

  /// Create a copy of PublicTrailSegment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? rideId = null,
    Object? point = freezed,
    Object? speedKmh = null,
    Object? slopePct = null,
    Object? intensity = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      rideId: null == rideId
          ? _self.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String,
      point: freezed == point
          ? _self.point
          : point // ignore: cast_nullable_to_non_nullable
              as LatLng?,
      speedKmh: null == speedKmh
          ? _self.speedKmh
          : speedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      slopePct: null == slopePct
          ? _self.slopePct
          : slopePct // ignore: cast_nullable_to_non_nullable
              as double,
      intensity: null == intensity
          ? _self.intensity
          : intensity // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [PublicTrailSegment].
extension PublicTrailSegmentPatterns on PublicTrailSegment {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_PublicTrailSegment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicTrailSegment() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_PublicTrailSegment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicTrailSegment():
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_PublicTrailSegment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicTrailSegment() when $default != null:
        return $default(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            @JsonKey(name: 'ride_id') String rideId,
            @JsonKey(fromJson: _parseGeography) LatLng? point,
            @JsonKey(name: 'speed_kmh') double speedKmh,
            @JsonKey(name: 'slope_pct') double slopePct,
            double intensity)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PublicTrailSegment() when $default != null:
        return $default(_that.id, _that.rideId, _that.point, _that.speedKmh,
            _that.slopePct, _that.intensity);
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            @JsonKey(name: 'ride_id') String rideId,
            @JsonKey(fromJson: _parseGeography) LatLng? point,
            @JsonKey(name: 'speed_kmh') double speedKmh,
            @JsonKey(name: 'slope_pct') double slopePct,
            double intensity)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicTrailSegment():
        return $default(_that.id, _that.rideId, _that.point, _that.speedKmh,
            _that.slopePct, _that.intensity);
      case _:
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            @JsonKey(name: 'ride_id') String rideId,
            @JsonKey(fromJson: _parseGeography) LatLng? point,
            @JsonKey(name: 'speed_kmh') double speedKmh,
            @JsonKey(name: 'slope_pct') double slopePct,
            double intensity)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PublicTrailSegment() when $default != null:
        return $default(_that.id, _that.rideId, _that.point, _that.speedKmh,
            _that.slopePct, _that.intensity);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PublicTrailSegment implements PublicTrailSegment {
  const _PublicTrailSegment(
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
  final LatLng? point;
  @override
  @JsonKey(name: 'speed_kmh')
  final double speedKmh;
  @override
  @JsonKey(name: 'slope_pct')
  final double slopePct;
  @override
  @JsonKey()
  final double intensity;

  /// Create a copy of PublicTrailSegment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PublicTrailSegmentCopyWith<_PublicTrailSegment> get copyWith =>
      __$PublicTrailSegmentCopyWithImpl<_PublicTrailSegment>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PublicTrailSegment &&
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

  @override
  String toString() {
    return 'PublicTrailSegment(id: $id, rideId: $rideId, point: $point, speedKmh: $speedKmh, slopePct: $slopePct, intensity: $intensity)';
  }
}

/// @nodoc
abstract mixin class _$PublicTrailSegmentCopyWith<$Res>
    implements $PublicTrailSegmentCopyWith<$Res> {
  factory _$PublicTrailSegmentCopyWith(
          _PublicTrailSegment value, $Res Function(_PublicTrailSegment) _then) =
      __$PublicTrailSegmentCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'ride_id') String rideId,
      @JsonKey(fromJson: _parseGeography) LatLng? point,
      @JsonKey(name: 'speed_kmh') double speedKmh,
      @JsonKey(name: 'slope_pct') double slopePct,
      double intensity});
}

/// @nodoc
class __$PublicTrailSegmentCopyWithImpl<$Res>
    implements _$PublicTrailSegmentCopyWith<$Res> {
  __$PublicTrailSegmentCopyWithImpl(this._self, this._then);

  final _PublicTrailSegment _self;
  final $Res Function(_PublicTrailSegment) _then;

  /// Create a copy of PublicTrailSegment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? rideId = null,
    Object? point = freezed,
    Object? speedKmh = null,
    Object? slopePct = null,
    Object? intensity = null,
  }) {
    return _then(_PublicTrailSegment(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      rideId: null == rideId
          ? _self.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String,
      point: freezed == point
          ? _self.point
          : point // ignore: cast_nullable_to_non_nullable
              as LatLng?,
      speedKmh: null == speedKmh
          ? _self.speedKmh
          : speedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      slopePct: null == slopePct
          ? _self.slopePct
          : slopePct // ignore: cast_nullable_to_non_nullable
              as double,
      intensity: null == intensity
          ? _self.intensity
          : intensity // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

// dart format on
