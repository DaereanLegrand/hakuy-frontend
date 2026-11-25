// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vgroup.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VGroup {

 String get id; String get name; String? get description;@JsonKey(name: 'cover_url') String? get coverUrl;@JsonKey(name: 'created_by_user_id') String get createdByUserId;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'my_role') String? get myRole;
/// Create a copy of VGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VGroupCopyWith<VGroup> get copyWith => _$VGroupCopyWithImpl<VGroup>(this as VGroup, _$identity);

  /// Serializes this VGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.createdByUserId, createdByUserId) || other.createdByUserId == createdByUserId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.myRole, myRole) || other.myRole == myRole));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,coverUrl,createdByUserId,createdAt,updatedAt,myRole);

@override
String toString() {
  return 'VGroup(id: $id, name: $name, description: $description, coverUrl: $coverUrl, createdByUserId: $createdByUserId, createdAt: $createdAt, updatedAt: $updatedAt, myRole: $myRole)';
}


}

/// @nodoc
abstract mixin class $VGroupCopyWith<$Res>  {
  factory $VGroupCopyWith(VGroup value, $Res Function(VGroup) _then) = _$VGroupCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description,@JsonKey(name: 'cover_url') String? coverUrl,@JsonKey(name: 'created_by_user_id') String createdByUserId,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'my_role') String? myRole
});




}
/// @nodoc
class _$VGroupCopyWithImpl<$Res>
    implements $VGroupCopyWith<$Res> {
  _$VGroupCopyWithImpl(this._self, this._then);

  final VGroup _self;
  final $Res Function(VGroup) _then;

/// Create a copy of VGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? coverUrl = freezed,Object? createdByUserId = null,Object? createdAt = null,Object? updatedAt = null,Object? myRole = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,createdByUserId: null == createdByUserId ? _self.createdByUserId : createdByUserId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,myRole: freezed == myRole ? _self.myRole : myRole // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VGroup].
extension VGroupPatterns on VGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VGroup value)  $default,){
final _that = this;
switch (_that) {
case _VGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VGroup value)?  $default,){
final _that = this;
switch (_that) {
case _VGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description, @JsonKey(name: 'cover_url')  String? coverUrl, @JsonKey(name: 'created_by_user_id')  String createdByUserId, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'my_role')  String? myRole)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VGroup() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.coverUrl,_that.createdByUserId,_that.createdAt,_that.updatedAt,_that.myRole);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description, @JsonKey(name: 'cover_url')  String? coverUrl, @JsonKey(name: 'created_by_user_id')  String createdByUserId, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'my_role')  String? myRole)  $default,) {final _that = this;
switch (_that) {
case _VGroup():
return $default(_that.id,_that.name,_that.description,_that.coverUrl,_that.createdByUserId,_that.createdAt,_that.updatedAt,_that.myRole);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description, @JsonKey(name: 'cover_url')  String? coverUrl, @JsonKey(name: 'created_by_user_id')  String createdByUserId, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'my_role')  String? myRole)?  $default,) {final _that = this;
switch (_that) {
case _VGroup() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.coverUrl,_that.createdByUserId,_that.createdAt,_that.updatedAt,_that.myRole);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VGroup implements VGroup {
  const _VGroup({required this.id, required this.name, this.description, @JsonKey(name: 'cover_url') this.coverUrl, @JsonKey(name: 'created_by_user_id') required this.createdByUserId, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'my_role') this.myRole});
  factory _VGroup.fromJson(Map<String, dynamic> json) => _$VGroupFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? description;
@override@JsonKey(name: 'cover_url') final  String? coverUrl;
@override@JsonKey(name: 'created_by_user_id') final  String createdByUserId;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'my_role') final  String? myRole;

/// Create a copy of VGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VGroupCopyWith<_VGroup> get copyWith => __$VGroupCopyWithImpl<_VGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VGroupToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverUrl, coverUrl) || other.coverUrl == coverUrl)&&(identical(other.createdByUserId, createdByUserId) || other.createdByUserId == createdByUserId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.myRole, myRole) || other.myRole == myRole));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,coverUrl,createdByUserId,createdAt,updatedAt,myRole);

@override
String toString() {
  return 'VGroup(id: $id, name: $name, description: $description, coverUrl: $coverUrl, createdByUserId: $createdByUserId, createdAt: $createdAt, updatedAt: $updatedAt, myRole: $myRole)';
}


}

/// @nodoc
abstract mixin class _$VGroupCopyWith<$Res> implements $VGroupCopyWith<$Res> {
  factory _$VGroupCopyWith(_VGroup value, $Res Function(_VGroup) _then) = __$VGroupCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description,@JsonKey(name: 'cover_url') String? coverUrl,@JsonKey(name: 'created_by_user_id') String createdByUserId,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'my_role') String? myRole
});




}
/// @nodoc
class __$VGroupCopyWithImpl<$Res>
    implements _$VGroupCopyWith<$Res> {
  __$VGroupCopyWithImpl(this._self, this._then);

  final _VGroup _self;
  final $Res Function(_VGroup) _then;

/// Create a copy of VGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? coverUrl = freezed,Object? createdByUserId = null,Object? createdAt = null,Object? updatedAt = null,Object? myRole = freezed,}) {
  return _then(_VGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,coverUrl: freezed == coverUrl ? _self.coverUrl : coverUrl // ignore: cast_nullable_to_non_nullable
as String?,createdByUserId: null == createdByUserId ? _self.createdByUserId : createdByUserId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,myRole: freezed == myRole ? _self.myRole : myRole // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
