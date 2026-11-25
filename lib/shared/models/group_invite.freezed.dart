// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'group_invite.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GroupInvite {

@JsonKey(name: 'id') String get membershipId;@JsonKey(name: 'group_id') String get groupId; String get role;@JsonKey(name: 'group_name') String? get groupName;
/// Create a copy of GroupInvite
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroupInviteCopyWith<GroupInvite> get copyWith => _$GroupInviteCopyWithImpl<GroupInvite>(this as GroupInvite, _$identity);

  /// Serializes this GroupInvite to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroupInvite&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.role, role) || other.role == role)&&(identical(other.groupName, groupName) || other.groupName == groupName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,membershipId,groupId,role,groupName);

@override
String toString() {
  return 'GroupInvite(membershipId: $membershipId, groupId: $groupId, role: $role, groupName: $groupName)';
}


}

/// @nodoc
abstract mixin class $GroupInviteCopyWith<$Res>  {
  factory $GroupInviteCopyWith(GroupInvite value, $Res Function(GroupInvite) _then) = _$GroupInviteCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id') String membershipId,@JsonKey(name: 'group_id') String groupId, String role,@JsonKey(name: 'group_name') String? groupName
});




}
/// @nodoc
class _$GroupInviteCopyWithImpl<$Res>
    implements $GroupInviteCopyWith<$Res> {
  _$GroupInviteCopyWithImpl(this._self, this._then);

  final GroupInvite _self;
  final $Res Function(GroupInvite) _then;

/// Create a copy of GroupInvite
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? membershipId = null,Object? groupId = null,Object? role = null,Object? groupName = freezed,}) {
  return _then(_self.copyWith(
membershipId: null == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,groupName: freezed == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GroupInvite].
extension GroupInvitePatterns on GroupInvite {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroupInvite value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroupInvite() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroupInvite value)  $default,){
final _that = this;
switch (_that) {
case _GroupInvite():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroupInvite value)?  $default,){
final _that = this;
switch (_that) {
case _GroupInvite() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String membershipId, @JsonKey(name: 'group_id')  String groupId,  String role, @JsonKey(name: 'group_name')  String? groupName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroupInvite() when $default != null:
return $default(_that.membershipId,_that.groupId,_that.role,_that.groupName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id')  String membershipId, @JsonKey(name: 'group_id')  String groupId,  String role, @JsonKey(name: 'group_name')  String? groupName)  $default,) {final _that = this;
switch (_that) {
case _GroupInvite():
return $default(_that.membershipId,_that.groupId,_that.role,_that.groupName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id')  String membershipId, @JsonKey(name: 'group_id')  String groupId,  String role, @JsonKey(name: 'group_name')  String? groupName)?  $default,) {final _that = this;
switch (_that) {
case _GroupInvite() when $default != null:
return $default(_that.membershipId,_that.groupId,_that.role,_that.groupName);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GroupInvite implements GroupInvite {
  const _GroupInvite({@JsonKey(name: 'id') required this.membershipId, @JsonKey(name: 'group_id') required this.groupId, this.role = 'member', @JsonKey(name: 'group_name') this.groupName});
  factory _GroupInvite.fromJson(Map<String, dynamic> json) => _$GroupInviteFromJson(json);

@override@JsonKey(name: 'id') final  String membershipId;
@override@JsonKey(name: 'group_id') final  String groupId;
@override@JsonKey() final  String role;
@override@JsonKey(name: 'group_name') final  String? groupName;

/// Create a copy of GroupInvite
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroupInviteCopyWith<_GroupInvite> get copyWith => __$GroupInviteCopyWithImpl<_GroupInvite>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GroupInviteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroupInvite&&(identical(other.membershipId, membershipId) || other.membershipId == membershipId)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.role, role) || other.role == role)&&(identical(other.groupName, groupName) || other.groupName == groupName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,membershipId,groupId,role,groupName);

@override
String toString() {
  return 'GroupInvite(membershipId: $membershipId, groupId: $groupId, role: $role, groupName: $groupName)';
}


}

/// @nodoc
abstract mixin class _$GroupInviteCopyWith<$Res> implements $GroupInviteCopyWith<$Res> {
  factory _$GroupInviteCopyWith(_GroupInvite value, $Res Function(_GroupInvite) _then) = __$GroupInviteCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id') String membershipId,@JsonKey(name: 'group_id') String groupId, String role,@JsonKey(name: 'group_name') String? groupName
});




}
/// @nodoc
class __$GroupInviteCopyWithImpl<$Res>
    implements _$GroupInviteCopyWith<$Res> {
  __$GroupInviteCopyWithImpl(this._self, this._then);

  final _GroupInvite _self;
  final $Res Function(_GroupInvite) _then;

/// Create a copy of GroupInvite
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? membershipId = null,Object? groupId = null,Object? role = null,Object? groupName = freezed,}) {
  return _then(_GroupInvite(
membershipId: null == membershipId ? _self.membershipId : membershipId // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,groupName: freezed == groupName ? _self.groupName : groupName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
