// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prisma_cooldown.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrismaCooldown {

@JsonKey(name: 'prisma_id') String get prismaId;@JsonKey(name: 'collected_at') DateTime get collectedAt;@JsonKey(name: 'respawn_hours') int get respawnHours;
/// Create a copy of PrismaCooldown
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrismaCooldownCopyWith<PrismaCooldown> get copyWith => _$PrismaCooldownCopyWithImpl<PrismaCooldown>(this as PrismaCooldown, _$identity);

  /// Serializes this PrismaCooldown to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrismaCooldown&&(identical(other.prismaId, prismaId) || other.prismaId == prismaId)&&(identical(other.collectedAt, collectedAt) || other.collectedAt == collectedAt)&&(identical(other.respawnHours, respawnHours) || other.respawnHours == respawnHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,prismaId,collectedAt,respawnHours);

@override
String toString() {
  return 'PrismaCooldown(prismaId: $prismaId, collectedAt: $collectedAt, respawnHours: $respawnHours)';
}


}

/// @nodoc
abstract mixin class $PrismaCooldownCopyWith<$Res>  {
  factory $PrismaCooldownCopyWith(PrismaCooldown value, $Res Function(PrismaCooldown) _then) = _$PrismaCooldownCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'prisma_id') String prismaId,@JsonKey(name: 'collected_at') DateTime collectedAt,@JsonKey(name: 'respawn_hours') int respawnHours
});




}
/// @nodoc
class _$PrismaCooldownCopyWithImpl<$Res>
    implements $PrismaCooldownCopyWith<$Res> {
  _$PrismaCooldownCopyWithImpl(this._self, this._then);

  final PrismaCooldown _self;
  final $Res Function(PrismaCooldown) _then;

/// Create a copy of PrismaCooldown
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? prismaId = null,Object? collectedAt = null,Object? respawnHours = null,}) {
  return _then(_self.copyWith(
prismaId: null == prismaId ? _self.prismaId : prismaId // ignore: cast_nullable_to_non_nullable
as String,collectedAt: null == collectedAt ? _self.collectedAt : collectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,respawnHours: null == respawnHours ? _self.respawnHours : respawnHours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PrismaCooldown].
extension PrismaCooldownPatterns on PrismaCooldown {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrismaCooldown value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrismaCooldown() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrismaCooldown value)  $default,){
final _that = this;
switch (_that) {
case _PrismaCooldown():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrismaCooldown value)?  $default,){
final _that = this;
switch (_that) {
case _PrismaCooldown() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'prisma_id')  String prismaId, @JsonKey(name: 'collected_at')  DateTime collectedAt, @JsonKey(name: 'respawn_hours')  int respawnHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrismaCooldown() when $default != null:
return $default(_that.prismaId,_that.collectedAt,_that.respawnHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'prisma_id')  String prismaId, @JsonKey(name: 'collected_at')  DateTime collectedAt, @JsonKey(name: 'respawn_hours')  int respawnHours)  $default,) {final _that = this;
switch (_that) {
case _PrismaCooldown():
return $default(_that.prismaId,_that.collectedAt,_that.respawnHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'prisma_id')  String prismaId, @JsonKey(name: 'collected_at')  DateTime collectedAt, @JsonKey(name: 'respawn_hours')  int respawnHours)?  $default,) {final _that = this;
switch (_that) {
case _PrismaCooldown() when $default != null:
return $default(_that.prismaId,_that.collectedAt,_that.respawnHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrismaCooldown extends PrismaCooldown {
  const _PrismaCooldown({@JsonKey(name: 'prisma_id') required this.prismaId, @JsonKey(name: 'collected_at') required this.collectedAt, @JsonKey(name: 'respawn_hours') required this.respawnHours}): super._();
  factory _PrismaCooldown.fromJson(Map<String, dynamic> json) => _$PrismaCooldownFromJson(json);

@override@JsonKey(name: 'prisma_id') final  String prismaId;
@override@JsonKey(name: 'collected_at') final  DateTime collectedAt;
@override@JsonKey(name: 'respawn_hours') final  int respawnHours;

/// Create a copy of PrismaCooldown
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrismaCooldownCopyWith<_PrismaCooldown> get copyWith => __$PrismaCooldownCopyWithImpl<_PrismaCooldown>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrismaCooldownToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrismaCooldown&&(identical(other.prismaId, prismaId) || other.prismaId == prismaId)&&(identical(other.collectedAt, collectedAt) || other.collectedAt == collectedAt)&&(identical(other.respawnHours, respawnHours) || other.respawnHours == respawnHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,prismaId,collectedAt,respawnHours);

@override
String toString() {
  return 'PrismaCooldown(prismaId: $prismaId, collectedAt: $collectedAt, respawnHours: $respawnHours)';
}


}

/// @nodoc
abstract mixin class _$PrismaCooldownCopyWith<$Res> implements $PrismaCooldownCopyWith<$Res> {
  factory _$PrismaCooldownCopyWith(_PrismaCooldown value, $Res Function(_PrismaCooldown) _then) = __$PrismaCooldownCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'prisma_id') String prismaId,@JsonKey(name: 'collected_at') DateTime collectedAt,@JsonKey(name: 'respawn_hours') int respawnHours
});




}
/// @nodoc
class __$PrismaCooldownCopyWithImpl<$Res>
    implements _$PrismaCooldownCopyWith<$Res> {
  __$PrismaCooldownCopyWithImpl(this._self, this._then);

  final _PrismaCooldown _self;
  final $Res Function(_PrismaCooldown) _then;

/// Create a copy of PrismaCooldown
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? prismaId = null,Object? collectedAt = null,Object? respawnHours = null,}) {
  return _then(_PrismaCooldown(
prismaId: null == prismaId ? _self.prismaId : prismaId // ignore: cast_nullable_to_non_nullable
as String,collectedAt: null == collectedAt ? _self.collectedAt : collectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,respawnHours: null == respawnHours ? _self.respawnHours : respawnHours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
