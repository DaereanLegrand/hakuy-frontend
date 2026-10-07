// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alleycat_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AlleyCatEvent {
  String get id;
  String get name;
  String? get description;
  DateTime get startsAt;
  DateTime get endsAt;
  String get status;
  bool get isActive;
  bool get qrEnabled;
  String get routeType;

  /// Create a copy of AlleyCatEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AlleyCatEventCopyWith<AlleyCatEvent> get copyWith =>
      _$AlleyCatEventCopyWithImpl<AlleyCatEvent>(
          this as AlleyCatEvent, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AlleyCatEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.qrEnabled, qrEnabled) ||
                other.qrEnabled == qrEnabled) &&
            (identical(other.routeType, routeType) ||
                other.routeType == routeType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, description, startsAt,
      endsAt, status, isActive, qrEnabled, routeType);

  @override
  String toString() {
    return 'AlleyCatEvent(id: $id, name: $name, description: $description, startsAt: $startsAt, endsAt: $endsAt, status: $status, isActive: $isActive, qrEnabled: $qrEnabled, routeType: $routeType)';
  }
}

/// @nodoc
abstract mixin class $AlleyCatEventCopyWith<$Res> {
  factory $AlleyCatEventCopyWith(
          AlleyCatEvent value, $Res Function(AlleyCatEvent) _then) =
      _$AlleyCatEventCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String name,
      String? description,
      DateTime startsAt,
      DateTime endsAt,
      String status,
      bool isActive,
      bool qrEnabled,
      String routeType});
}

/// @nodoc
class _$AlleyCatEventCopyWithImpl<$Res>
    implements $AlleyCatEventCopyWith<$Res> {
  _$AlleyCatEventCopyWithImpl(this._self, this._then);

  final AlleyCatEvent _self;
  final $Res Function(AlleyCatEvent) _then;

  /// Create a copy of AlleyCatEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? startsAt = null,
    Object? endsAt = null,
    Object? status = null,
    Object? isActive = null,
    Object? qrEnabled = null,
    Object? routeType = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      startsAt: null == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endsAt: null == endsAt
          ? _self.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      qrEnabled: null == qrEnabled
          ? _self.qrEnabled
          : qrEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      routeType: null == routeType
          ? _self.routeType
          : routeType // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// Adds pattern-matching-related methods to [AlleyCatEvent].
extension AlleyCatEventPatterns on AlleyCatEvent {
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
    TResult Function(_AlleyCatEvent value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEvent() when $default != null:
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
    TResult Function(_AlleyCatEvent value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEvent():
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
    TResult? Function(_AlleyCatEvent value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEvent() when $default != null:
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
            String name,
            String? description,
            DateTime startsAt,
            DateTime endsAt,
            String status,
            bool isActive,
            bool qrEnabled,
            String routeType)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEvent() when $default != null:
        return $default(_that.id, _that.name, _that.description, _that.startsAt,
            _that.endsAt, _that.status, _that.isActive, _that.qrEnabled,
            _that.routeType);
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
            String name,
            String? description,
            DateTime startsAt,
            DateTime endsAt,
            String status,
            bool isActive,
            bool qrEnabled,
            String routeType)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEvent():
        return $default(_that.id, _that.name, _that.description, _that.startsAt,
            _that.endsAt, _that.status, _that.isActive, _that.qrEnabled,
            _that.routeType);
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
            String name,
            String? description,
            DateTime startsAt,
            DateTime endsAt,
            String status,
            bool isActive,
            bool qrEnabled,
            String routeType)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEvent() when $default != null:
        return $default(_that.id, _that.name, _that.description, _that.startsAt,
            _that.endsAt, _that.status, _that.isActive, _that.qrEnabled,
            _that.routeType);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AlleyCatEvent implements AlleyCatEvent {
  const _AlleyCatEvent(
      {required this.id,
      required this.name,
      this.description,
      required this.startsAt,
      required this.endsAt,
      required this.status,
      required this.isActive,
      this.qrEnabled = false,
      this.routeType = 'loop'});

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final DateTime startsAt;
  @override
  final DateTime endsAt;
  @override
  final String status;
  @override
  final bool isActive;
  @override
  @JsonKey()
  final bool qrEnabled;
  @override
  @JsonKey()
  final String routeType;

  /// Create a copy of AlleyCatEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AlleyCatEventCopyWith<_AlleyCatEvent> get copyWith =>
      __$AlleyCatEventCopyWithImpl<_AlleyCatEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AlleyCatEvent &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.startsAt, startsAt) ||
                other.startsAt == startsAt) &&
            (identical(other.endsAt, endsAt) || other.endsAt == endsAt) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.qrEnabled, qrEnabled) ||
                other.qrEnabled == qrEnabled) &&
            (identical(other.routeType, routeType) ||
                other.routeType == routeType));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, description, startsAt,
      endsAt, status, isActive, qrEnabled, routeType);

  @override
  String toString() {
    return 'AlleyCatEvent(id: $id, name: $name, description: $description, startsAt: $startsAt, endsAt: $endsAt, status: $status, isActive: $isActive, qrEnabled: $qrEnabled, routeType: $routeType)';
  }
}

/// @nodoc
abstract mixin class _$AlleyCatEventCopyWith<$Res>
    implements $AlleyCatEventCopyWith<$Res> {
  factory _$AlleyCatEventCopyWith(
          _AlleyCatEvent value, $Res Function(_AlleyCatEvent) _then) =
      __$AlleyCatEventCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String? description,
      DateTime startsAt,
      DateTime endsAt,
      String status,
      bool isActive,
      bool qrEnabled,
      String routeType});
}

/// @nodoc
class __$AlleyCatEventCopyWithImpl<$Res>
    implements _$AlleyCatEventCopyWith<$Res> {
  __$AlleyCatEventCopyWithImpl(this._self, this._then);

  final _AlleyCatEvent _self;
  final $Res Function(_AlleyCatEvent) _then;

  /// Create a copy of AlleyCatEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? startsAt = null,
    Object? endsAt = null,
    Object? status = null,
    Object? isActive = null,
    Object? qrEnabled = null,
    Object? routeType = null,
  }) {
    return _then(_AlleyCatEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      startsAt: null == startsAt
          ? _self.startsAt
          : startsAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endsAt: null == endsAt
          ? _self.endsAt
          : endsAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      qrEnabled: null == qrEnabled
          ? _self.qrEnabled
          : qrEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      routeType: null == routeType
          ? _self.routeType
          : routeType // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
