// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prisma_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrismaItem {
  String get id;
  @JsonKey(fromJson: _parseGeography)
  LatLng? get location;
  String get rarity;
  String? get shape;
  @JsonKey(name: 'shard_value')
  int get shardValue;
  @JsonKey(name: 'respawn_hours')
  int get respawnHours;

  /// Create a copy of PrismaItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PrismaItemCopyWith<PrismaItem> get copyWith =>
      _$PrismaItemCopyWithImpl<PrismaItem>(this as PrismaItem, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PrismaItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.rarity, rarity) || other.rarity == rarity) &&
            (identical(other.shape, shape) || other.shape == shape) &&
            (identical(other.shardValue, shardValue) ||
                other.shardValue == shardValue) &&
            (identical(other.respawnHours, respawnHours) ||
                other.respawnHours == respawnHours));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, location, rarity, shape, shardValue, respawnHours);

  @override
  String toString() {
    return 'PrismaItem(id: $id, location: $location, rarity: $rarity, shape: $shape, shardValue: $shardValue, respawnHours: $respawnHours)';
  }
}

/// @nodoc
abstract mixin class $PrismaItemCopyWith<$Res> {
  factory $PrismaItemCopyWith(
          PrismaItem value, $Res Function(PrismaItem) _then) =
      _$PrismaItemCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      @JsonKey(fromJson: _parseGeography) LatLng? location,
      String rarity,
      String? shape,
      @JsonKey(name: 'shard_value') int shardValue,
      @JsonKey(name: 'respawn_hours') int respawnHours});
}

/// @nodoc
class _$PrismaItemCopyWithImpl<$Res> implements $PrismaItemCopyWith<$Res> {
  _$PrismaItemCopyWithImpl(this._self, this._then);

  final PrismaItem _self;
  final $Res Function(PrismaItem) _then;

  /// Create a copy of PrismaItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? location = freezed,
    Object? rarity = null,
    Object? shape = freezed,
    Object? shardValue = null,
    Object? respawnHours = null,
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
      rarity: null == rarity
          ? _self.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String,
      shape: freezed == shape
          ? _self.shape
          : shape // ignore: cast_nullable_to_non_nullable
              as String?,
      shardValue: null == shardValue
          ? _self.shardValue
          : shardValue // ignore: cast_nullable_to_non_nullable
              as int,
      respawnHours: null == respawnHours
          ? _self.respawnHours
          : respawnHours // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [PrismaItem].
extension PrismaItemPatterns on PrismaItem {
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
    TResult Function(_PrismaItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PrismaItem() when $default != null:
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
    TResult Function(_PrismaItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrismaItem():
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
    TResult? Function(_PrismaItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrismaItem() when $default != null:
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
            String rarity,
            String? shape,
            @JsonKey(name: 'shard_value') int shardValue,
            @JsonKey(name: 'respawn_hours') int respawnHours)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PrismaItem() when $default != null:
        return $default(_that.id, _that.location, _that.rarity, _that.shape,
            _that.shardValue, _that.respawnHours);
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
            String rarity,
            String? shape,
            @JsonKey(name: 'shard_value') int shardValue,
            @JsonKey(name: 'respawn_hours') int respawnHours)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrismaItem():
        return $default(_that.id, _that.location, _that.rarity, _that.shape,
            _that.shardValue, _that.respawnHours);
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
            String rarity,
            String? shape,
            @JsonKey(name: 'shard_value') int shardValue,
            @JsonKey(name: 'respawn_hours') int respawnHours)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PrismaItem() when $default != null:
        return $default(_that.id, _that.location, _that.rarity, _that.shape,
            _that.shardValue, _that.respawnHours);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _PrismaItem implements PrismaItem {
  const _PrismaItem(
      {required this.id,
      @JsonKey(fromJson: _parseGeography) required this.location,
      this.rarity = 'bronce',
      this.shape,
      @JsonKey(name: 'shard_value') this.shardValue = 0,
      @JsonKey(name: 'respawn_hours') this.respawnHours = 1});

  @override
  final String id;
  @override
  @JsonKey(fromJson: _parseGeography)
  final LatLng? location;
  @override
  @JsonKey()
  final String rarity;
  @override
  final String? shape;
  @override
  @JsonKey(name: 'shard_value')
  final int shardValue;
  @override
  @JsonKey(name: 'respawn_hours')
  final int respawnHours;

  /// Create a copy of PrismaItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PrismaItemCopyWith<_PrismaItem> get copyWith =>
      __$PrismaItemCopyWithImpl<_PrismaItem>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PrismaItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.rarity, rarity) || other.rarity == rarity) &&
            (identical(other.shape, shape) || other.shape == shape) &&
            (identical(other.shardValue, shardValue) ||
                other.shardValue == shardValue) &&
            (identical(other.respawnHours, respawnHours) ||
                other.respawnHours == respawnHours));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, location, rarity, shape, shardValue, respawnHours);

  @override
  String toString() {
    return 'PrismaItem(id: $id, location: $location, rarity: $rarity, shape: $shape, shardValue: $shardValue, respawnHours: $respawnHours)';
  }
}

/// @nodoc
abstract mixin class _$PrismaItemCopyWith<$Res>
    implements $PrismaItemCopyWith<$Res> {
  factory _$PrismaItemCopyWith(
          _PrismaItem value, $Res Function(_PrismaItem) _then) =
      __$PrismaItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(fromJson: _parseGeography) LatLng? location,
      String rarity,
      String? shape,
      @JsonKey(name: 'shard_value') int shardValue,
      @JsonKey(name: 'respawn_hours') int respawnHours});
}

/// @nodoc
class __$PrismaItemCopyWithImpl<$Res> implements _$PrismaItemCopyWith<$Res> {
  __$PrismaItemCopyWithImpl(this._self, this._then);

  final _PrismaItem _self;
  final $Res Function(_PrismaItem) _then;

  /// Create a copy of PrismaItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? location = freezed,
    Object? rarity = null,
    Object? shape = freezed,
    Object? shardValue = null,
    Object? respawnHours = null,
  }) {
    return _then(_PrismaItem(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as LatLng?,
      rarity: null == rarity
          ? _self.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String,
      shape: freezed == shape
          ? _self.shape
          : shape // ignore: cast_nullable_to_non_nullable
              as String?,
      shardValue: null == shardValue
          ? _self.shardValue
          : shardValue // ignore: cast_nullable_to_non_nullable
              as int,
      respawnHours: null == respawnHours
          ? _self.respawnHours
          : respawnHours // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
