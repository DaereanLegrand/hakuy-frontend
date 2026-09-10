// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alleycat_checkpoint.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AlleyCatCheckpoint {
  String get id;
  String get eventId;
  String get name;
  String? get description;
  @JsonKey(name: 'image_url')
  String? get imageUrl;
  @JsonKey(fromJson: _parseGeography)
  LatLng? get location;
  @JsonKey(name: 'radius_m')
  double get radiusM;
  @JsonKey(name: 'sort_order')
  int get sortOrder;
  @JsonKey(name: 'is_start')
  bool get isStart;
  @JsonKey(name: 'is_active')
  bool get isActive;
  @JsonKey(name: 'qr_required')
  bool? get qrRequired;

  /// Create a copy of AlleyCatCheckpoint
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AlleyCatCheckpointCopyWith<AlleyCatCheckpoint> get copyWith =>
      _$AlleyCatCheckpointCopyWithImpl<AlleyCatCheckpoint>(
          this as AlleyCatCheckpoint, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AlleyCatCheckpoint &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.radiusM, radiusM) || other.radiusM == radiusM) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.isStart, isStart) || other.isStart == isStart) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.qrRequired, qrRequired) ||
                other.qrRequired == qrRequired));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, eventId, name, description,
      imageUrl, location, radiusM, sortOrder, isStart, isActive, qrRequired);

  @override
  String toString() {
    return 'AlleyCatCheckpoint(id: $id, eventId: $eventId, name: $name, description: $description, imageUrl: $imageUrl, location: $location, radiusM: $radiusM, sortOrder: $sortOrder, isStart: $isStart, isActive: $isActive, qrRequired: $qrRequired)';
  }
}

/// @nodoc
abstract mixin class $AlleyCatCheckpointCopyWith<$Res> {
  factory $AlleyCatCheckpointCopyWith(
          AlleyCatCheckpoint value, $Res Function(AlleyCatCheckpoint) _then) =
      _$AlleyCatCheckpointCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String eventId,
      String name,
      String? description,
      @JsonKey(name: 'image_url') String? imageUrl,
      @JsonKey(fromJson: _parseGeography) LatLng? location,
      @JsonKey(name: 'radius_m') double radiusM,
      @JsonKey(name: 'sort_order') int sortOrder,
      @JsonKey(name: 'is_start') bool isStart,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'qr_required') bool? qrRequired});
}

/// @nodoc
class _$AlleyCatCheckpointCopyWithImpl<$Res>
    implements $AlleyCatCheckpointCopyWith<$Res> {
  _$AlleyCatCheckpointCopyWithImpl(this._self, this._then);

  final AlleyCatCheckpoint _self;
  final $Res Function(AlleyCatCheckpoint) _then;

  /// Create a copy of AlleyCatCheckpoint
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? eventId = null,
    Object? name = null,
    Object? description = freezed,
    Object? imageUrl = freezed,
    Object? location = freezed,
    Object? radiusM = null,
    Object? sortOrder = null,
    Object? isStart = null,
    Object? isActive = null,
    Object? qrRequired = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      eventId: null == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as LatLng?,
      radiusM: null == radiusM
          ? _self.radiusM
          : radiusM // ignore: cast_nullable_to_non_nullable
              as double,
      sortOrder: null == sortOrder
          ? _self.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      isStart: null == isStart
          ? _self.isStart
          : isStart // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      qrRequired: freezed == qrRequired
          ? _self.qrRequired
          : qrRequired // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AlleyCatCheckpoint].
extension AlleyCatCheckpointPatterns on AlleyCatCheckpoint {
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
    TResult Function(_AlleyCatCheckpoint value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlleyCatCheckpoint() when $default != null:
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
    TResult Function(_AlleyCatCheckpoint value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatCheckpoint():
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
    TResult? Function(_AlleyCatCheckpoint value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatCheckpoint() when $default != null:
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
            String eventId,
            String name,
            String? description,
            @JsonKey(name: 'image_url') String? imageUrl,
            @JsonKey(fromJson: _parseGeography) LatLng? location,
            @JsonKey(name: 'radius_m') double radiusM,
            @JsonKey(name: 'sort_order') int sortOrder,
            @JsonKey(name: 'is_start') bool isStart,
            @JsonKey(name: 'is_active') bool isActive,
            @JsonKey(name: 'qr_required') bool? qrRequired)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AlleyCatCheckpoint() when $default != null:
        return $default(
            _that.id,
            _that.eventId,
            _that.name,
            _that.description,
            _that.imageUrl,
            _that.location,
            _that.radiusM,
            _that.sortOrder,
            _that.isStart,
            _that.isActive,
            _that.qrRequired);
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
            String eventId,
            String name,
            String? description,
            @JsonKey(name: 'image_url') String? imageUrl,
            @JsonKey(fromJson: _parseGeography) LatLng? location,
            @JsonKey(name: 'radius_m') double radiusM,
            @JsonKey(name: 'sort_order') int sortOrder,
            @JsonKey(name: 'is_start') bool isStart,
            @JsonKey(name: 'is_active') bool isActive,
            @JsonKey(name: 'qr_required') bool? qrRequired)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatCheckpoint():
        return $default(
            _that.id,
            _that.eventId,
            _that.name,
            _that.description,
            _that.imageUrl,
            _that.location,
            _that.radiusM,
            _that.sortOrder,
            _that.isStart,
            _that.isActive,
            _that.qrRequired);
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
            String eventId,
            String name,
            String? description,
            @JsonKey(name: 'image_url') String? imageUrl,
            @JsonKey(fromJson: _parseGeography) LatLng? location,
            @JsonKey(name: 'radius_m') double radiusM,
            @JsonKey(name: 'sort_order') int sortOrder,
            @JsonKey(name: 'is_start') bool isStart,
            @JsonKey(name: 'is_active') bool isActive,
            @JsonKey(name: 'qr_required') bool? qrRequired)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AlleyCatCheckpoint() when $default != null:
        return $default(
            _that.id,
            _that.eventId,
            _that.name,
            _that.description,
            _that.imageUrl,
            _that.location,
            _that.radiusM,
            _that.sortOrder,
            _that.isStart,
            _that.isActive,
            _that.qrRequired);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AlleyCatCheckpoint implements AlleyCatCheckpoint {
  const _AlleyCatCheckpoint(
      {required this.id,
      required this.eventId,
      required this.name,
      this.description,
      @JsonKey(name: 'image_url') this.imageUrl,
      @JsonKey(fromJson: _parseGeography) required this.location,
      @JsonKey(name: 'radius_m')
      this.radiusM = AppConstants.alleycatCheckpointRadiusMeters,
      @JsonKey(name: 'sort_order') required this.sortOrder,
      @JsonKey(name: 'is_start') required this.isStart,
      @JsonKey(name: 'is_active') this.isActive = true,
      @JsonKey(name: 'qr_required') this.qrRequired});

  @override
  final String id;
  @override
  final String eventId;
  @override
  final String name;
  @override
  final String? description;
  @override
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  @override
  @JsonKey(fromJson: _parseGeography)
  final LatLng? location;
  @override
  @JsonKey(name: 'radius_m')
  final double radiusM;
  @override
  @JsonKey(name: 'sort_order')
  final int sortOrder;
  @override
  @JsonKey(name: 'is_start')
  final bool isStart;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'qr_required')
  final bool? qrRequired;

  /// Create a copy of AlleyCatCheckpoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AlleyCatCheckpointCopyWith<_AlleyCatCheckpoint> get copyWith =>
      __$AlleyCatCheckpointCopyWithImpl<_AlleyCatCheckpoint>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AlleyCatCheckpoint &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.radiusM, radiusM) || other.radiusM == radiusM) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.isStart, isStart) || other.isStart == isStart) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.qrRequired, qrRequired) ||
                other.qrRequired == qrRequired));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, eventId, name, description,
      imageUrl, location, radiusM, sortOrder, isStart, isActive, qrRequired);

  @override
  String toString() {
    return 'AlleyCatCheckpoint(id: $id, eventId: $eventId, name: $name, description: $description, imageUrl: $imageUrl, location: $location, radiusM: $radiusM, sortOrder: $sortOrder, isStart: $isStart, isActive: $isActive, qrRequired: $qrRequired)';
  }
}

/// @nodoc
abstract mixin class _$AlleyCatCheckpointCopyWith<$Res>
    implements $AlleyCatCheckpointCopyWith<$Res> {
  factory _$AlleyCatCheckpointCopyWith(
          _AlleyCatCheckpoint value, $Res Function(_AlleyCatCheckpoint) _then) =
      __$AlleyCatCheckpointCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String eventId,
      String name,
      String? description,
      @JsonKey(name: 'image_url') String? imageUrl,
      @JsonKey(fromJson: _parseGeography) LatLng? location,
      @JsonKey(name: 'radius_m') double radiusM,
      @JsonKey(name: 'sort_order') int sortOrder,
      @JsonKey(name: 'is_start') bool isStart,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'qr_required') bool? qrRequired});
}

/// @nodoc
class __$AlleyCatCheckpointCopyWithImpl<$Res>
    implements _$AlleyCatCheckpointCopyWith<$Res> {
  __$AlleyCatCheckpointCopyWithImpl(this._self, this._then);

  final _AlleyCatCheckpoint _self;
  final $Res Function(_AlleyCatCheckpoint) _then;

  /// Create a copy of AlleyCatCheckpoint
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? eventId = null,
    Object? name = null,
    Object? description = freezed,
    Object? imageUrl = freezed,
    Object? location = freezed,
    Object? radiusM = null,
    Object? sortOrder = null,
    Object? isStart = null,
    Object? isActive = null,
    Object? qrRequired = freezed,
  }) {
    return _then(_AlleyCatCheckpoint(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      eventId: null == eventId
          ? _self.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _self.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as LatLng?,
      radiusM: null == radiusM
          ? _self.radiusM
          : radiusM // ignore: cast_nullable_to_non_nullable
              as double,
      sortOrder: null == sortOrder
          ? _self.sortOrder
          : sortOrder // ignore: cast_nullable_to_non_nullable
              as int,
      isStart: null == isStart
          ? _self.isStart
          : isStart // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _self.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      qrRequired: freezed == qrRequired
          ? _self.qrRequired
          : qrRequired // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

// dart format on
