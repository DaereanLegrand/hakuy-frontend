// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pit_stop.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PitStop {
  String get id;
  @JsonKey(fromJson: _parseGeography)
  LatLng? get location;
  String get name;
  String get type;
  @JsonKey(name: 'challenge_description')
  String? get challengeDescription;
  @JsonKey(name: 'radius_m')
  double get radiusM;

  /// Create a copy of PitStop
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PitStopCopyWith<PitStop> get copyWith =>
      _$PitStopCopyWithImpl<PitStop>(this as PitStop, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PitStop &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.challengeDescription, challengeDescription) ||
                other.challengeDescription == challengeDescription) &&
            (identical(other.radiusM, radiusM) || other.radiusM == radiusM));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, location, name, type, challengeDescription, radiusM);

  @override
  String toString() {
    return 'PitStop(id: $id, location: $location, name: $name, type: $type, challengeDescription: $challengeDescription, radiusM: $radiusM)';
  }
}

/// @nodoc
abstract mixin class $PitStopCopyWith<$Res> {
  factory $PitStopCopyWith(PitStop value, $Res Function(PitStop) _then) =
      _$PitStopCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      @JsonKey(fromJson: _parseGeography) LatLng? location,
      String name,
      String type,
      @JsonKey(name: 'challenge_description') String? challengeDescription,
      @JsonKey(name: 'radius_m') double radiusM});
}

/// @nodoc
class _$PitStopCopyWithImpl<$Res> implements $PitStopCopyWith<$Res> {
  _$PitStopCopyWithImpl(this._self, this._then);

  final PitStop _self;
  final $Res Function(PitStop) _then;

  /// Create a copy of PitStop
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? location = freezed,
    Object? name = null,
    Object? type = null,
    Object? challengeDescription = freezed,
    Object? radiusM = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as LatLng?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      challengeDescription: freezed == challengeDescription
          ? _self.challengeDescription
          : challengeDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      radiusM: null == radiusM
          ? _self.radiusM
          : radiusM // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// Adds pattern-matching-related methods to [PitStop].
extension PitStopPatterns on PitStop {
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
    TResult Function(_PitStop value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PitStop() when $default != null:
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
    TResult Function(_PitStop value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PitStop():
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
    TResult? Function(_PitStop value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PitStop() when $default != null:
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
            @JsonKey(fromJson: _parseGeography) LatLng? location,
            String name,
            String type,
            @JsonKey(name: 'challenge_description')
            String? challengeDescription,
            @JsonKey(name: 'radius_m') double radiusM)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PitStop() when $default != null:
        return $default(_that.id, _that.location, _that.name, _that.type,
            _that.challengeDescription, _that.radiusM);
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
            @JsonKey(fromJson: _parseGeography) LatLng? location,
            String name,
            String type,
            @JsonKey(name: 'challenge_description')
            String? challengeDescription,
            @JsonKey(name: 'radius_m') double radiusM)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PitStop():
        return $default(_that.id, _that.location, _that.name, _that.type,
            _that.challengeDescription, _that.radiusM);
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
            @JsonKey(fromJson: _parseGeography) LatLng? location,
            String name,
            String type,
            @JsonKey(name: 'challenge_description')
            String? challengeDescription,
            @JsonKey(name: 'radius_m') double radiusM)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PitStop() when $default != null:
        return $default(_that.id, _that.location, _that.name, _that.type,
            _that.challengeDescription, _that.radiusM);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PitStop implements PitStop {
  const _PitStop(
      {required this.id,
      @JsonKey(fromJson: _parseGeography) required this.location,
      required this.name,
      this.type = 'casual',
      @JsonKey(name: 'challenge_description') this.challengeDescription,
      @JsonKey(name: 'radius_m')
      this.radiusM = AppConstants.pitStopCheckInRadiusMeters});

  @override
  final String id;
  @override
  @JsonKey(fromJson: _parseGeography)
  final LatLng? location;
  @override
  final String name;
  @override
  @JsonKey()
  final String type;
  @override
  @JsonKey(name: 'challenge_description')
  final String? challengeDescription;
  @override
  @JsonKey(name: 'radius_m')
  final double radiusM;

  /// Create a copy of PitStop
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PitStopCopyWith<_PitStop> get copyWith =>
      __$PitStopCopyWithImpl<_PitStop>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PitStop &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.challengeDescription, challengeDescription) ||
                other.challengeDescription == challengeDescription) &&
            (identical(other.radiusM, radiusM) || other.radiusM == radiusM));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, location, name, type, challengeDescription, radiusM);

  @override
  String toString() {
    return 'PitStop(id: $id, location: $location, name: $name, type: $type, challengeDescription: $challengeDescription, radiusM: $radiusM)';
  }
}

/// @nodoc
abstract mixin class _$PitStopCopyWith<$Res> implements $PitStopCopyWith<$Res> {
  factory _$PitStopCopyWith(_PitStop value, $Res Function(_PitStop) _then) =
      __$PitStopCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(fromJson: _parseGeography) LatLng? location,
      String name,
      String type,
      @JsonKey(name: 'challenge_description') String? challengeDescription,
      @JsonKey(name: 'radius_m') double radiusM});
}

/// @nodoc
class __$PitStopCopyWithImpl<$Res> implements _$PitStopCopyWith<$Res> {
  __$PitStopCopyWithImpl(this._self, this._then);

  final _PitStop _self;
  final $Res Function(_PitStop) _then;

  /// Create a copy of PitStop
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? location = freezed,
    Object? name = null,
    Object? type = null,
    Object? challengeDescription = freezed,
    Object? radiusM = null,
  }) {
    return _then(_PitStop(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as LatLng?,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      challengeDescription: freezed == challengeDescription
          ? _self.challengeDescription
          : challengeDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      radiusM: null == radiusM
          ? _self.radiusM
          : radiusM // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

// dart format on
