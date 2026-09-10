// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alleycat_arrival.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AlleyCatArrival {
  String get runId;
  String get checkpointId;
  DateTime get arrivedAt;
  double get latitude;
  double get longitude;
  double? get accuracyM;
  double? get distanceToTargetM;

  /// Create a copy of AlleyCatArrival
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AlleyCatArrivalCopyWith<AlleyCatArrival> get copyWith =>
      _$AlleyCatArrivalCopyWithImpl<AlleyCatArrival>(
          this as AlleyCatArrival, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AlleyCatArrival &&
            (identical(other.runId, runId) || other.runId == runId) &&
            (identical(other.checkpointId, checkpointId) ||
                other.checkpointId == checkpointId) &&
            (identical(other.arrivedAt, arrivedAt) ||
                other.arrivedAt == arrivedAt) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.accuracyM, accuracyM) ||
                other.accuracyM == accuracyM) &&
            (identical(other.distanceToTargetM, distanceToTargetM) ||
                other.distanceToTargetM == distanceToTargetM));
  }

  @override
  int get hashCode => Object.hash(runtimeType, runId, checkpointId, arrivedAt,
      latitude, longitude, accuracyM, distanceToTargetM);

  @override
  String toString() {
    return 'AlleyCatArrival(runId: $runId, checkpointId: $checkpointId, arrivedAt: $arrivedAt, latitude: $latitude, longitude: $longitude, accuracyM: $accuracyM, distanceToTargetM: $distanceToTargetM)';
  }
}

/// @nodoc
abstract mixin class $AlleyCatArrivalCopyWith<$Res> {
  factory $AlleyCatArrivalCopyWith(
          AlleyCatArrival value, $Res Function(AlleyCatArrival) _then) =
      _$AlleyCatArrivalCopyWithImpl;
  @useResult
  $Res call(
      {String runId,
      String checkpointId,
      DateTime arrivedAt,
      double latitude,
      double longitude,
      double? accuracyM,
      double? distanceToTargetM});
}

/// @nodoc
class _$AlleyCatArrivalCopyWithImpl<$Res>
    implements $AlleyCatArrivalCopyWith<$Res> {
  _$AlleyCatArrivalCopyWithImpl(this._self, this._then);

  final AlleyCatArrival _self;
  final $Res Function(AlleyCatArrival) _then;

  /// Create a copy of AlleyCatArrival
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? runId = null,
    Object? checkpointId = null,
    Object? arrivedAt = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? accuracyM = freezed,
    Object? distanceToTargetM = freezed,
  }) {
    return _then(_self.copyWith(
      runId: null == runId
          ? _self.runId
          : runId // ignore: cast_nullable_to_non_nullable
              as String,
      checkpointId: null == checkpointId
          ? _self.checkpointId
          : checkpointId // ignore: cast_nullable_to_non_nullable
              as String,
      arrivedAt: null == arrivedAt
          ? _self.arrivedAt
          : arrivedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      latitude: null == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      accuracyM: freezed == accuracyM
          ? _self.accuracyM
          : accuracyM // ignore: cast_nullable_to_non_nullable
              as double?,
      distanceToTargetM: freezed == distanceToTargetM
          ? _self.distanceToTargetM
          : distanceToTargetM // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AlleyCatArrival].
extension AlleyCatArrivalPatterns on AlleyCatArrival {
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
    TResult Function(_AlleyCatArrival value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlleyCatArrival() when $default != null:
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
    TResult Function(_AlleyCatArrival value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatArrival():
        return $default(_that);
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
    TResult? Function(_AlleyCatArrival value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatArrival() when $default != null:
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
            String runId,
            String checkpointId,
            DateTime arrivedAt,
            double latitude,
            double longitude,
            double? accuracyM,
            double? distanceToTargetM)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlleyCatArrival() when $default != null:
        return $default(
            _that.runId,
            _that.checkpointId,
            _that.arrivedAt,
            _that.latitude,
            _that.longitude,
            _that.accuracyM,
            _that.distanceToTargetM);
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
            String runId,
            String checkpointId,
            DateTime arrivedAt,
            double latitude,
            double longitude,
            double? accuracyM,
            double? distanceToTargetM)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatArrival():
        return $default(
            _that.runId,
            _that.checkpointId,
            _that.arrivedAt,
            _that.latitude,
            _that.longitude,
            _that.accuracyM,
            _that.distanceToTargetM);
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
            String runId,
            String checkpointId,
            DateTime arrivedAt,
            double latitude,
            double longitude,
            double? accuracyM,
            double? distanceToTargetM)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatArrival() when $default != null:
        return $default(
            _that.runId,
            _that.checkpointId,
            _that.arrivedAt,
            _that.latitude,
            _that.longitude,
            _that.accuracyM,
            _that.distanceToTargetM);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AlleyCatArrival implements AlleyCatArrival {
  const _AlleyCatArrival(
      {required this.runId,
      required this.checkpointId,
      required this.arrivedAt,
      required this.latitude,
      required this.longitude,
      this.accuracyM,
      this.distanceToTargetM});

  @override
  final String runId;
  @override
  final String checkpointId;
  @override
  final DateTime arrivedAt;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final double? accuracyM;
  @override
  final double? distanceToTargetM;

  /// Create a copy of AlleyCatArrival
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AlleyCatArrivalCopyWith<_AlleyCatArrival> get copyWith =>
      __$AlleyCatArrivalCopyWithImpl<_AlleyCatArrival>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AlleyCatArrival &&
            (identical(other.runId, runId) || other.runId == runId) &&
            (identical(other.checkpointId, checkpointId) ||
                other.checkpointId == checkpointId) &&
            (identical(other.arrivedAt, arrivedAt) ||
                other.arrivedAt == arrivedAt) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.accuracyM, accuracyM) ||
                other.accuracyM == accuracyM) &&
            (identical(other.distanceToTargetM, distanceToTargetM) ||
                other.distanceToTargetM == distanceToTargetM));
  }

  @override
  int get hashCode => Object.hash(runtimeType, runId, checkpointId, arrivedAt,
      latitude, longitude, accuracyM, distanceToTargetM);

  @override
  String toString() {
    return 'AlleyCatArrival(runId: $runId, checkpointId: $checkpointId, arrivedAt: $arrivedAt, latitude: $latitude, longitude: $longitude, accuracyM: $accuracyM, distanceToTargetM: $distanceToTargetM)';
  }
}

/// @nodoc
abstract mixin class _$AlleyCatArrivalCopyWith<$Res>
    implements $AlleyCatArrivalCopyWith<$Res> {
  factory _$AlleyCatArrivalCopyWith(
          _AlleyCatArrival value, $Res Function(_AlleyCatArrival) _then) =
      __$AlleyCatArrivalCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String runId,
      String checkpointId,
      DateTime arrivedAt,
      double latitude,
      double longitude,
      double? accuracyM,
      double? distanceToTargetM});
}

/// @nodoc
class __$AlleyCatArrivalCopyWithImpl<$Res>
    implements _$AlleyCatArrivalCopyWith<$Res> {
  __$AlleyCatArrivalCopyWithImpl(this._self, this._then);

  final _AlleyCatArrival _self;
  final $Res Function(_AlleyCatArrival) _then;

  /// Create a copy of AlleyCatArrival
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? runId = null,
    Object? checkpointId = null,
    Object? arrivedAt = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? accuracyM = freezed,
    Object? distanceToTargetM = freezed,
  }) {
    return _then(_AlleyCatArrival(
      runId: null == runId
          ? _self.runId
          : runId // ignore: cast_nullable_to_non_nullable
              as String,
      checkpointId: null == checkpointId
          ? _self.checkpointId
          : checkpointId // ignore: cast_nullable_to_non_nullable
              as String,
      arrivedAt: null == arrivedAt
          ? _self.arrivedAt
          : arrivedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      latitude: null == latitude
          ? _self.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _self.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      accuracyM: freezed == accuracyM
          ? _self.accuracyM
          : accuracyM // ignore: cast_nullable_to_non_nullable
              as double?,
      distanceToTargetM: freezed == distanceToTargetM
          ? _self.distanceToTargetM
          : distanceToTargetM // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

// dart format on
