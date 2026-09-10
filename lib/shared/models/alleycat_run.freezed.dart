// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alleycat_run.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AlleyCatRun {
  String get runId;
  String get status;
  DateTime? get startedAt;
  DateTime? get finishedAt;
  int? get totalSeconds;
  double? get distanceM;
  double? get elevationGainM;
  String? get rideId;
  DateTime? get arrivedAt;
  String? get confirmedByUserId;
  String? get eventId;
  String? get eventName;
  int? get checkpointCount;
  int? get remaining;

  /// Create a copy of AlleyCatRun
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AlleyCatRunCopyWith<AlleyCatRun> get copyWith =>
      _$AlleyCatRunCopyWithImpl<AlleyCatRun>(this as AlleyCatRun, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AlleyCatRun &&
            (identical(other.runId, runId) || other.runId == runId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.finishedAt, finishedAt) ||
                other.finishedAt == finishedAt) &&
            (identical(other.totalSeconds, totalSeconds) ||
                other.totalSeconds == totalSeconds) &&
            (identical(other.distanceM, distanceM) ||
                other.distanceM == distanceM) &&
            (identical(other.elevationGainM, elevationGainM) ||
                other.elevationGainM == elevationGainM) &&
            (identical(other.rideId, rideId) || other.rideId == rideId) &&
            (identical(other.arrivedAt, arrivedAt) ||
                other.arrivedAt == arrivedAt) &&
            (identical(other.confirmedByUserId, confirmedByUserId) ||
                other.confirmedByUserId == confirmedByUserId) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.eventName, eventName) ||
                other.eventName == eventName) &&
            (identical(other.checkpointCount, checkpointCount) ||
                other.checkpointCount == checkpointCount) &&
            (identical(other.remaining, remaining) ||
                other.remaining == remaining));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      runId,
      status,
      startedAt,
      finishedAt,
      totalSeconds,
      distanceM,
      elevationGainM,
      rideId,
      arrivedAt,
      confirmedByUserId,
      eventId,
      eventName,
      checkpointCount,
      remaining);

  @override
  String toString() {
    return 'AlleyCatRun(runId: $runId, status: $status, startedAt: $startedAt, finishedAt: $finishedAt, totalSeconds: $totalSeconds, distanceM: $distanceM, elevationGainM: $elevationGainM, rideId: $rideId, arrivedAt: $arrivedAt, confirmedByUserId: $confirmedByUserId, eventId: $eventId, eventName: $eventName, checkpointCount: $checkpointCount, remaining: $remaining)';
  }
}

/// @nodoc
abstract mixin class $AlleyCatRunCopyWith<$Res> {
  factory $AlleyCatRunCopyWith(
          AlleyCatRun value, $Res Function(AlleyCatRun) _then) =
      _$AlleyCatRunCopyWithImpl;
  @useResult
  $Res call(
      {String runId,
      String status,
      DateTime? startedAt,
      DateTime? finishedAt,
      int? totalSeconds,
      double? distanceM,
      double? elevationGainM,
      String? rideId,
      DateTime? arrivedAt,
      String? confirmedByUserId,
      String? eventId,
      String? eventName,
      int? checkpointCount,
      int? remaining});
}

/// @nodoc
class _$AlleyCatRunCopyWithImpl<$Res> implements $AlleyCatRunCopyWith<$Res> {
  _$AlleyCatRunCopyWithImpl(this._self, this._then);

  final AlleyCatRun _self;
  final $Res Function(AlleyCatRun) _then;

  /// Create a copy of AlleyCatRun
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? runId = null,
    Object? status = null,
    Object? startedAt = freezed,
    Object? finishedAt = freezed,
    Object? totalSeconds = freezed,
    Object? distanceM = freezed,
    Object? elevationGainM = freezed,
    Object? rideId = freezed,
    Object? arrivedAt = freezed,
    Object? confirmedByUserId = freezed,
    Object? eventId = freezed,
    Object? eventName = freezed,
    Object? checkpointCount = freezed,
    Object? remaining = freezed,
  }) {
    return _then(_self.copyWith(
      runId: null == runId
          ? _self.runId
          : runId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      startedAt: freezed == startedAt
          ? _self.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      finishedAt: freezed == finishedAt
          ? _self.finishedAt
          : finishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalSeconds: freezed == totalSeconds
          ? _self.totalSeconds
          : totalSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
      distanceM: freezed == distanceM
          ? _self.distanceM
          : distanceM // ignore: cast_nullable_to_non_nullable
              as double?,
      elevationGainM: freezed == elevationGainM
          ? _self.elevationGainM
          : elevationGainM // ignore: cast_nullable_to_non_nullable
              as double?,
      rideId: freezed == rideId
          ? _self.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String?,
      arrivedAt: freezed == arrivedAt
          ? _self.arrivedAt
          : arrivedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      confirmedByUserId: freezed == confirmedByUserId
          ? _self.confirmedByUserId
          : confirmedByUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      eventId: freezed == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
      eventName: freezed == eventName
          ? _self.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String?,
      checkpointCount: freezed == checkpointCount
          ? _self.checkpointCount
          : checkpointCount // ignore: cast_nullable_to_non_nullable
              as int?,
      remaining: freezed == remaining
          ? _self.remaining
          : remaining // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AlleyCatRun].
extension AlleyCatRunPatterns on AlleyCatRun {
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
    TResult Function(_AlleyCatRun value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlleyCatRun() when $default != null:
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
    TResult Function(_AlleyCatRun value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatRun():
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
    TResult? Function(_AlleyCatRun value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatRun() when $default != null:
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
            String status,
            DateTime? startedAt,
            DateTime? finishedAt,
            int? totalSeconds,
            double? distanceM,
            double? elevationGainM,
            String? rideId,
            DateTime? arrivedAt,
            String? confirmedByUserId,
            String? eventId,
            String? eventName,
            int? checkpointCount,
            int? remaining)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlleyCatRun() when $default != null:
        return $default(
            _that.runId,
            _that.status,
            _that.startedAt,
            _that.finishedAt,
            _that.totalSeconds,
            _that.distanceM,
            _that.elevationGainM,
            _that.rideId,
            _that.arrivedAt,
            _that.confirmedByUserId,
            _that.eventId,
            _that.eventName,
            _that.checkpointCount,
            _that.remaining);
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
            String status,
            DateTime? startedAt,
            DateTime? finishedAt,
            int? totalSeconds,
            double? distanceM,
            double? elevationGainM,
            String? rideId,
            DateTime? arrivedAt,
            String? confirmedByUserId,
            String? eventId,
            String? eventName,
            int? checkpointCount,
            int? remaining)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatRun():
        return $default(
            _that.runId,
            _that.status,
            _that.startedAt,
            _that.finishedAt,
            _that.totalSeconds,
            _that.distanceM,
            _that.elevationGainM,
            _that.rideId,
            _that.arrivedAt,
            _that.confirmedByUserId,
            _that.eventId,
            _that.eventName,
            _that.checkpointCount,
            _that.remaining);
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
            String status,
            DateTime? startedAt,
            DateTime? finishedAt,
            int? totalSeconds,
            double? distanceM,
            double? elevationGainM,
            String? rideId,
            DateTime? arrivedAt,
            String? confirmedByUserId,
            String? eventId,
            String? eventName,
            int? checkpointCount,
            int? remaining)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatRun() when $default != null:
        return $default(
            _that.runId,
            _that.status,
            _that.startedAt,
            _that.finishedAt,
            _that.totalSeconds,
            _that.distanceM,
            _that.elevationGainM,
            _that.rideId,
            _that.arrivedAt,
            _that.confirmedByUserId,
            _that.eventId,
            _that.eventName,
            _that.checkpointCount,
            _that.remaining);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AlleyCatRun implements AlleyCatRun {
  const _AlleyCatRun(
      {required this.runId,
      required this.status,
      this.startedAt,
      this.finishedAt,
      this.totalSeconds,
      this.distanceM,
      this.elevationGainM,
      this.rideId,
      this.arrivedAt,
      this.confirmedByUserId,
      this.eventId,
      this.eventName,
      this.checkpointCount,
      this.remaining});

  @override
  final String runId;
  @override
  final String status;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? finishedAt;
  @override
  final int? totalSeconds;
  @override
  final double? distanceM;
  @override
  final double? elevationGainM;
  @override
  final String? rideId;
  @override
  final DateTime? arrivedAt;
  @override
  final String? confirmedByUserId;
  @override
  final String? eventId;
  @override
  final String? eventName;
  @override
  final int? checkpointCount;
  @override
  final int? remaining;

  /// Create a copy of AlleyCatRun
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AlleyCatRunCopyWith<_AlleyCatRun> get copyWith =>
      __$AlleyCatRunCopyWithImpl<_AlleyCatRun>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AlleyCatRun &&
            (identical(other.runId, runId) || other.runId == runId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.finishedAt, finishedAt) ||
                other.finishedAt == finishedAt) &&
            (identical(other.totalSeconds, totalSeconds) ||
                other.totalSeconds == totalSeconds) &&
            (identical(other.distanceM, distanceM) ||
                other.distanceM == distanceM) &&
            (identical(other.elevationGainM, elevationGainM) ||
                other.elevationGainM == elevationGainM) &&
            (identical(other.rideId, rideId) || other.rideId == rideId) &&
            (identical(other.arrivedAt, arrivedAt) ||
                other.arrivedAt == arrivedAt) &&
            (identical(other.confirmedByUserId, confirmedByUserId) ||
                other.confirmedByUserId == confirmedByUserId) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.eventName, eventName) ||
                other.eventName == eventName) &&
            (identical(other.checkpointCount, checkpointCount) ||
                other.checkpointCount == checkpointCount) &&
            (identical(other.remaining, remaining) ||
                other.remaining == remaining));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      runId,
      status,
      startedAt,
      finishedAt,
      totalSeconds,
      distanceM,
      elevationGainM,
      rideId,
      arrivedAt,
      confirmedByUserId,
      eventId,
      eventName,
      checkpointCount,
      remaining);

  @override
  String toString() {
    return 'AlleyCatRun(runId: $runId, status: $status, startedAt: $startedAt, finishedAt: $finishedAt, totalSeconds: $totalSeconds, distanceM: $distanceM, elevationGainM: $elevationGainM, rideId: $rideId, arrivedAt: $arrivedAt, confirmedByUserId: $confirmedByUserId, eventId: $eventId, eventName: $eventName, checkpointCount: $checkpointCount, remaining: $remaining)';
  }
}

/// @nodoc
abstract mixin class _$AlleyCatRunCopyWith<$Res>
    implements $AlleyCatRunCopyWith<$Res> {
  factory _$AlleyCatRunCopyWith(
          _AlleyCatRun value, $Res Function(_AlleyCatRun) _then) =
      __$AlleyCatRunCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String runId,
      String status,
      DateTime? startedAt,
      DateTime? finishedAt,
      int? totalSeconds,
      double? distanceM,
      double? elevationGainM,
      String? rideId,
      DateTime? arrivedAt,
      String? confirmedByUserId,
      String? eventId,
      String? eventName,
      int? checkpointCount,
      int? remaining});
}

/// @nodoc
class __$AlleyCatRunCopyWithImpl<$Res> implements _$AlleyCatRunCopyWith<$Res> {
  __$AlleyCatRunCopyWithImpl(this._self, this._then);

  final _AlleyCatRun _self;
  final $Res Function(_AlleyCatRun) _then;

  /// Create a copy of AlleyCatRun
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? runId = null,
    Object? status = null,
    Object? startedAt = freezed,
    Object? finishedAt = freezed,
    Object? totalSeconds = freezed,
    Object? distanceM = freezed,
    Object? elevationGainM = freezed,
    Object? rideId = freezed,
    Object? arrivedAt = freezed,
    Object? confirmedByUserId = freezed,
    Object? eventId = freezed,
    Object? eventName = freezed,
    Object? checkpointCount = freezed,
    Object? remaining = freezed,
  }) {
    return _then(_AlleyCatRun(
      runId: null == runId
          ? _self.runId
          : runId // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      startedAt: freezed == startedAt
          ? _self.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      finishedAt: freezed == finishedAt
          ? _self.finishedAt
          : finishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      totalSeconds: freezed == totalSeconds
          ? _self.totalSeconds
          : totalSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
      distanceM: freezed == distanceM
          ? _self.distanceM
          : distanceM // ignore: cast_nullable_to_non_nullable
              as double?,
      elevationGainM: freezed == elevationGainM
          ? _self.elevationGainM
          : elevationGainM // ignore: cast_nullable_to_non_nullable
              as double?,
      rideId: freezed == rideId
          ? _self.rideId
          : rideId // ignore: cast_nullable_to_non_nullable
              as String?,
      arrivedAt: freezed == arrivedAt
          ? _self.arrivedAt
          : arrivedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      confirmedByUserId: freezed == confirmedByUserId
          ? _self.confirmedByUserId
          : confirmedByUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      eventId: freezed == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
      eventName: freezed == eventName
          ? _self.eventName
          : eventName // ignore: cast_nullable_to_non_nullable
              as String?,
      checkpointCount: freezed == checkpointCount
          ? _self.checkpointCount
          : checkpointCount // ignore: cast_nullable_to_non_nullable
              as int?,
      remaining: freezed == remaining
          ? _self.remaining
          : remaining // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
