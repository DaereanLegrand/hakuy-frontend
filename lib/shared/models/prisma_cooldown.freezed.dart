// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prisma_cooldown.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PrismaCooldown _$PrismaCooldownFromJson(Map<String, dynamic> json) {
  return _PrismaCooldown.fromJson(json);
}

/// @nodoc
mixin _$PrismaCooldown {
  @JsonKey(name: 'prisma_id')
  String get prismaId => throw _privateConstructorUsedError;
  @JsonKey(name: 'collected_at')
  DateTime get collectedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'respawn_hours')
  int get respawnHours => throw _privateConstructorUsedError;

  /// Serializes this PrismaCooldown to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrismaCooldown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrismaCooldownCopyWith<PrismaCooldown> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrismaCooldownCopyWith<$Res> {
  factory $PrismaCooldownCopyWith(
          PrismaCooldown value, $Res Function(PrismaCooldown) then) =
      _$PrismaCooldownCopyWithImpl<$Res, PrismaCooldown>;
  @useResult
  $Res call(
      {@JsonKey(name: 'prisma_id') String prismaId,
      @JsonKey(name: 'collected_at') DateTime collectedAt,
      @JsonKey(name: 'respawn_hours') int respawnHours});
}

/// @nodoc
class _$PrismaCooldownCopyWithImpl<$Res, $Val extends PrismaCooldown>
    implements $PrismaCooldownCopyWith<$Res> {
  _$PrismaCooldownCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrismaCooldown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? prismaId = null,
    Object? collectedAt = null,
    Object? respawnHours = null,
  }) {
    return _then(_value.copyWith(
      prismaId: null == prismaId
          ? _value.prismaId
          : prismaId // ignore: cast_nullable_to_non_nullable
              as String,
      collectedAt: null == collectedAt
          ? _value.collectedAt
          : collectedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      respawnHours: null == respawnHours
          ? _value.respawnHours
          : respawnHours // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PrismaCooldownImplCopyWith<$Res>
    implements $PrismaCooldownCopyWith<$Res> {
  factory _$$PrismaCooldownImplCopyWith(_$PrismaCooldownImpl value,
          $Res Function(_$PrismaCooldownImpl) then) =
      __$$PrismaCooldownImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'prisma_id') String prismaId,
      @JsonKey(name: 'collected_at') DateTime collectedAt,
      @JsonKey(name: 'respawn_hours') int respawnHours});
}

/// @nodoc
class __$$PrismaCooldownImplCopyWithImpl<$Res>
    extends _$PrismaCooldownCopyWithImpl<$Res, _$PrismaCooldownImpl>
    implements _$$PrismaCooldownImplCopyWith<$Res> {
  __$$PrismaCooldownImplCopyWithImpl(
      _$PrismaCooldownImpl _value, $Res Function(_$PrismaCooldownImpl) _then)
      : super(_value, _then);

  /// Create a copy of PrismaCooldown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? prismaId = null,
    Object? collectedAt = null,
    Object? respawnHours = null,
  }) {
    return _then(_$PrismaCooldownImpl(
      prismaId: null == prismaId
          ? _value.prismaId
          : prismaId // ignore: cast_nullable_to_non_nullable
              as String,
      collectedAt: null == collectedAt
          ? _value.collectedAt
          : collectedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      respawnHours: null == respawnHours
          ? _value.respawnHours
          : respawnHours // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PrismaCooldownImpl extends _PrismaCooldown {
  const _$PrismaCooldownImpl(
      {@JsonKey(name: 'prisma_id') required this.prismaId,
      @JsonKey(name: 'collected_at') required this.collectedAt,
      @JsonKey(name: 'respawn_hours') required this.respawnHours})
      : super._();

  factory _$PrismaCooldownImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrismaCooldownImplFromJson(json);

  @override
  @JsonKey(name: 'prisma_id')
  final String prismaId;
  @override
  @JsonKey(name: 'collected_at')
  final DateTime collectedAt;
  @override
  @JsonKey(name: 'respawn_hours')
  final int respawnHours;

  @override
  String toString() {
    return 'PrismaCooldown(prismaId: $prismaId, collectedAt: $collectedAt, respawnHours: $respawnHours)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrismaCooldownImpl &&
            (identical(other.prismaId, prismaId) ||
                other.prismaId == prismaId) &&
            (identical(other.collectedAt, collectedAt) ||
                other.collectedAt == collectedAt) &&
            (identical(other.respawnHours, respawnHours) ||
                other.respawnHours == respawnHours));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, prismaId, collectedAt, respawnHours);

  /// Create a copy of PrismaCooldown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrismaCooldownImplCopyWith<_$PrismaCooldownImpl> get copyWith =>
      __$$PrismaCooldownImplCopyWithImpl<_$PrismaCooldownImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrismaCooldownImplToJson(
      this,
    );
  }
}

abstract class _PrismaCooldown extends PrismaCooldown {
  const factory _PrismaCooldown(
          {@JsonKey(name: 'prisma_id') required final String prismaId,
          @JsonKey(name: 'collected_at') required final DateTime collectedAt,
          @JsonKey(name: 'respawn_hours') required final int respawnHours}) =
      _$PrismaCooldownImpl;
  const _PrismaCooldown._() : super._();

  factory _PrismaCooldown.fromJson(Map<String, dynamic> json) =
      _$PrismaCooldownImpl.fromJson;

  @override
  @JsonKey(name: 'prisma_id')
  String get prismaId;
  @override
  @JsonKey(name: 'collected_at')
  DateTime get collectedAt;
  @override
  @JsonKey(name: 'respawn_hours')
  int get respawnHours;

  /// Create a copy of PrismaCooldown
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrismaCooldownImplCopyWith<_$PrismaCooldownImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
