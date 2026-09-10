// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alleycat_event_staff.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AlleyCatEventStaff {
  String get userId;
  String get eventId;
  String get scope;
  String? get checkpointId;
  DateTime? get grantedAt;
  String? get displayName;
  String? get avatarUrl;

  /// Create a copy of AlleyCatEventStaff
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AlleyCatEventStaffCopyWith<AlleyCatEventStaff> get copyWith =>
      _$AlleyCatEventStaffCopyWithImpl<AlleyCatEventStaff>(
          this as AlleyCatEventStaff, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AlleyCatEventStaff &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.scope, scope) || other.scope == scope) &&
            (identical(other.checkpointId, checkpointId) ||
                other.checkpointId == checkpointId) &&
            (identical(other.grantedAt, grantedAt) ||
                other.grantedAt == grantedAt) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, eventId, scope,
      checkpointId, grantedAt, displayName, avatarUrl);

  @override
  String toString() {
    return 'AlleyCatEventStaff(userId: $userId, eventId: $eventId, scope: $scope, checkpointId: $checkpointId, grantedAt: $grantedAt, displayName: $displayName, avatarUrl: $avatarUrl)';
  }
}

/// @nodoc
abstract mixin class $AlleyCatEventStaffCopyWith<$Res> {
  factory $AlleyCatEventStaffCopyWith(
          AlleyCatEventStaff value, $Res Function(AlleyCatEventStaff) _then) =
      _$AlleyCatEventStaffCopyWithImpl;
  @useResult
  $Res call(
      {String userId,
      String eventId,
      String scope,
      String? checkpointId,
      DateTime? grantedAt,
      String? displayName,
      String? avatarUrl});
}

/// @nodoc
class _$AlleyCatEventStaffCopyWithImpl<$Res>
    implements $AlleyCatEventStaffCopyWith<$Res> {
  _$AlleyCatEventStaffCopyWithImpl(this._self, this._then);

  final AlleyCatEventStaff _self;
  final $Res Function(AlleyCatEventStaff) _then;

  /// Create a copy of AlleyCatEventStaff
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? eventId = null,
    Object? scope = null,
    Object? checkpointId = freezed,
    Object? grantedAt = freezed,
    Object? displayName = freezed,
    Object? avatarUrl = freezed,
  }) {
    return _then(_self.copyWith(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      eventId: null == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
      scope: null == scope
          ? _self.scope
          : scope // ignore: cast_nullable_to_non_nullable
              as String,
      checkpointId: freezed == checkpointId
          ? _self.checkpointId
          : checkpointId // ignore: cast_nullable_to_non_nullable
              as String?,
      grantedAt: freezed == grantedAt
          ? _self.grantedAt
          : grantedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      displayName: freezed == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _self.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AlleyCatEventStaff].
extension AlleyCatEventStaffPatterns on AlleyCatEventStaff {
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
    TResult Function(_AlleyCatEventStaff value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEventStaff() when $default != null:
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
    TResult Function(_AlleyCatEventStaff value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEventStaff():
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
    TResult? Function(_AlleyCatEventStaff value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEventStaff() when $default != null:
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
            String userId,
            String eventId,
            String scope,
            String? checkpointId,
            DateTime? grantedAt,
            String? displayName,
            String? avatarUrl)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEventStaff() when $default != null:
        return $default(
            _that.userId,
            _that.eventId,
            _that.scope,
            _that.checkpointId,
            _that.grantedAt,
            _that.displayName,
            _that.avatarUrl);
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
            String userId,
            String eventId,
            String scope,
            String? checkpointId,
            DateTime? grantedAt,
            String? displayName,
            String? avatarUrl)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEventStaff():
        return $default(
            _that.userId,
            _that.eventId,
            _that.scope,
            _that.checkpointId,
            _that.grantedAt,
            _that.displayName,
            _that.avatarUrl);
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
            String userId,
            String eventId,
            String scope,
            String? checkpointId,
            DateTime? grantedAt,
            String? displayName,
            String? avatarUrl)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatEventStaff() when $default != null:
        return $default(
            _that.userId,
            _that.eventId,
            _that.scope,
            _that.checkpointId,
            _that.grantedAt,
            _that.displayName,
            _that.avatarUrl);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AlleyCatEventStaff implements AlleyCatEventStaff {
  const _AlleyCatEventStaff(
      {required this.userId,
      required this.eventId,
      required this.scope,
      this.checkpointId,
      this.grantedAt,
      this.displayName,
      this.avatarUrl});

  @override
  final String userId;
  @override
  final String eventId;
  @override
  final String scope;
  @override
  final String? checkpointId;
  @override
  final DateTime? grantedAt;
  @override
  final String? displayName;
  @override
  final String? avatarUrl;

  /// Create a copy of AlleyCatEventStaff
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AlleyCatEventStaffCopyWith<_AlleyCatEventStaff> get copyWith =>
      __$AlleyCatEventStaffCopyWithImpl<_AlleyCatEventStaff>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AlleyCatEventStaff &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.scope, scope) || other.scope == scope) &&
            (identical(other.checkpointId, checkpointId) ||
                other.checkpointId == checkpointId) &&
            (identical(other.grantedAt, grantedAt) ||
                other.grantedAt == grantedAt) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userId, eventId, scope,
      checkpointId, grantedAt, displayName, avatarUrl);

  @override
  String toString() {
    return 'AlleyCatEventStaff(userId: $userId, eventId: $eventId, scope: $scope, checkpointId: $checkpointId, grantedAt: $grantedAt, displayName: $displayName, avatarUrl: $avatarUrl)';
  }
}

/// @nodoc
abstract mixin class _$AlleyCatEventStaffCopyWith<$Res>
    implements $AlleyCatEventStaffCopyWith<$Res> {
  factory _$AlleyCatEventStaffCopyWith(
          _AlleyCatEventStaff value, $Res Function(_AlleyCatEventStaff) _then) =
      __$AlleyCatEventStaffCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String userId,
      String eventId,
      String scope,
      String? checkpointId,
      DateTime? grantedAt,
      String? displayName,
      String? avatarUrl});
}

/// @nodoc
class __$AlleyCatEventStaffCopyWithImpl<$Res>
    implements _$AlleyCatEventStaffCopyWith<$Res> {
  __$AlleyCatEventStaffCopyWithImpl(this._self, this._then);

  final _AlleyCatEventStaff _self;
  final $Res Function(_AlleyCatEventStaff) _then;

  /// Create a copy of AlleyCatEventStaff
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? userId = null,
    Object? eventId = null,
    Object? scope = null,
    Object? checkpointId = freezed,
    Object? grantedAt = freezed,
    Object? displayName = freezed,
    Object? avatarUrl = freezed,
  }) {
    return _then(_AlleyCatEventStaff(
      userId: null == userId
          ? _self.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      eventId: null == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
      scope: null == scope
          ? _self.scope
          : scope // ignore: cast_nullable_to_non_nullable
              as String,
      checkpointId: freezed == checkpointId
          ? _self.checkpointId
          : checkpointId // ignore: cast_nullable_to_non_nullable
              as String?,
      grantedAt: freezed == grantedAt
          ? _self.grantedAt
          : grantedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      displayName: freezed == displayName
          ? _self.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _self.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
