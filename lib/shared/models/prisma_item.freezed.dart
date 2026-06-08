// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prisma_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PrismaItem {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseGeography)
  LatLng get location => throw _privateConstructorUsedError;
  String get rarity => throw _privateConstructorUsedError;
  String? get shape => throw _privateConstructorUsedError;
  @JsonKey(name: 'shard_value')
  int get shardValue => throw _privateConstructorUsedError;
  @JsonKey(name: 'respawn_hours')
  int get respawnHours => throw _privateConstructorUsedError;

  /// Create a copy of PrismaItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrismaItemCopyWith<PrismaItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrismaItemCopyWith<$Res> {
  factory $PrismaItemCopyWith(
          PrismaItem value, $Res Function(PrismaItem) then) =
      _$PrismaItemCopyWithImpl<$Res, PrismaItem>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(fromJson: _parseGeography) LatLng location,
      String rarity,
      String? shape,
      @JsonKey(name: 'shard_value') int shardValue,
      @JsonKey(name: 'respawn_hours') int respawnHours});
}

/// @nodoc
class _$PrismaItemCopyWithImpl<$Res, $Val extends PrismaItem>
    implements $PrismaItemCopyWith<$Res> {
  _$PrismaItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrismaItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? location = null,
    Object? rarity = null,
    Object? shape = freezed,
    Object? shardValue = null,
    Object? respawnHours = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LatLng,
      rarity: null == rarity
          ? _value.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String,
      shape: freezed == shape
          ? _value.shape
          : shape // ignore: cast_nullable_to_non_nullable
              as String?,
      shardValue: null == shardValue
          ? _value.shardValue
          : shardValue // ignore: cast_nullable_to_non_nullable
              as int,
      respawnHours: null == respawnHours
          ? _value.respawnHours
          : respawnHours // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PrismaItemImplCopyWith<$Res>
    implements $PrismaItemCopyWith<$Res> {
  factory _$$PrismaItemImplCopyWith(
          _$PrismaItemImpl value, $Res Function(_$PrismaItemImpl) then) =
      __$$PrismaItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(fromJson: _parseGeography) LatLng location,
      String rarity,
      String? shape,
      @JsonKey(name: 'shard_value') int shardValue,
      @JsonKey(name: 'respawn_hours') int respawnHours});
}

/// @nodoc
class __$$PrismaItemImplCopyWithImpl<$Res>
    extends _$PrismaItemCopyWithImpl<$Res, _$PrismaItemImpl>
    implements _$$PrismaItemImplCopyWith<$Res> {
  __$$PrismaItemImplCopyWithImpl(
      _$PrismaItemImpl _value, $Res Function(_$PrismaItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of PrismaItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? location = null,
    Object? rarity = null,
    Object? shape = freezed,
    Object? shardValue = null,
    Object? respawnHours = null,
  }) {
    return _then(_$PrismaItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LatLng,
      rarity: null == rarity
          ? _value.rarity
          : rarity // ignore: cast_nullable_to_non_nullable
              as String,
      shape: freezed == shape
          ? _value.shape
          : shape // ignore: cast_nullable_to_non_nullable
              as String?,
      shardValue: null == shardValue
          ? _value.shardValue
          : shardValue // ignore: cast_nullable_to_non_nullable
              as int,
      respawnHours: null == respawnHours
          ? _value.respawnHours
          : respawnHours // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$PrismaItemImpl implements _PrismaItem {
  const _$PrismaItemImpl(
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
  final LatLng location;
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

  @override
  String toString() {
    return 'PrismaItem(id: $id, location: $location, rarity: $rarity, shape: $shape, shardValue: $shardValue, respawnHours: $respawnHours)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrismaItemImpl &&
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

  /// Create a copy of PrismaItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrismaItemImplCopyWith<_$PrismaItemImpl> get copyWith =>
      __$$PrismaItemImplCopyWithImpl<_$PrismaItemImpl>(this, _$identity);
}

abstract class _PrismaItem implements PrismaItem {
  const factory _PrismaItem(
          {required final String id,
          @JsonKey(fromJson: _parseGeography) required final LatLng location,
          final String rarity,
          final String? shape,
          @JsonKey(name: 'shard_value') final int shardValue,
          @JsonKey(name: 'respawn_hours') final int respawnHours}) =
      _$PrismaItemImpl;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _parseGeography)
  LatLng get location;
  @override
  String get rarity;
  @override
  String? get shape;
  @override
  @JsonKey(name: 'shard_value')
  int get shardValue;
  @override
  @JsonKey(name: 'respawn_hours')
  int get respawnHours;

  /// Create a copy of PrismaItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrismaItemImplCopyWith<_$PrismaItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
