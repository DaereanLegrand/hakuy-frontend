// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_search_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserSearchResult {

 String get id; String? get username; String? get handle;@JsonKey(name: 'profile_visibility') String get profileVisibility;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'friendship_status') FriendshipStatus? get friendshipStatus;@JsonKey(name: 'friendship_requester_id') String? get friendshipRequesterId;
/// Create a copy of UserSearchResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSearchResultCopyWith<UserSearchResult> get copyWith => _$UserSearchResultCopyWithImpl<UserSearchResult>(this as UserSearchResult, _$identity);

  /// Serializes this UserSearchResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSearchResult&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.handle, handle) || other.handle == handle)&&(identical(other.profileVisibility, profileVisibility) || other.profileVisibility == profileVisibility)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.friendshipStatus, friendshipStatus) || other.friendshipStatus == friendshipStatus)&&(identical(other.friendshipRequesterId, friendshipRequesterId) || other.friendshipRequesterId == friendshipRequesterId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,handle,profileVisibility,avatarUrl,friendshipStatus,friendshipRequesterId);

@override
String toString() {
  return 'UserSearchResult(id: $id, username: $username, handle: $handle, profileVisibility: $profileVisibility, avatarUrl: $avatarUrl, friendshipStatus: $friendshipStatus, friendshipRequesterId: $friendshipRequesterId)';
}


}

/// @nodoc
abstract mixin class $UserSearchResultCopyWith<$Res>  {
  factory $UserSearchResultCopyWith(UserSearchResult value, $Res Function(UserSearchResult) _then) = _$UserSearchResultCopyWithImpl;
@useResult
$Res call({
 String id, String? username, String? handle,@JsonKey(name: 'profile_visibility') String profileVisibility,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'friendship_status') FriendshipStatus? friendshipStatus,@JsonKey(name: 'friendship_requester_id') String? friendshipRequesterId
});




}
/// @nodoc
class _$UserSearchResultCopyWithImpl<$Res>
    implements $UserSearchResultCopyWith<$Res> {
  _$UserSearchResultCopyWithImpl(this._self, this._then);

  final UserSearchResult _self;
  final $Res Function(UserSearchResult) _then;

/// Create a copy of UserSearchResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = freezed,Object? handle = freezed,Object? profileVisibility = null,Object? avatarUrl = freezed,Object? friendshipStatus = freezed,Object? friendshipRequesterId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,handle: freezed == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String?,profileVisibility: null == profileVisibility ? _self.profileVisibility : profileVisibility // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,friendshipStatus: freezed == friendshipStatus ? _self.friendshipStatus : friendshipStatus // ignore: cast_nullable_to_non_nullable
as FriendshipStatus?,friendshipRequesterId: freezed == friendshipRequesterId ? _self.friendshipRequesterId : friendshipRequesterId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserSearchResult].
extension UserSearchResultPatterns on UserSearchResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSearchResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSearchResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSearchResult value)  $default,){
final _that = this;
switch (_that) {
case _UserSearchResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSearchResult value)?  $default,){
final _that = this;
switch (_that) {
case _UserSearchResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? username,  String? handle, @JsonKey(name: 'profile_visibility')  String profileVisibility, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'friendship_status')  FriendshipStatus? friendshipStatus, @JsonKey(name: 'friendship_requester_id')  String? friendshipRequesterId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSearchResult() when $default != null:
return $default(_that.id,_that.username,_that.handle,_that.profileVisibility,_that.avatarUrl,_that.friendshipStatus,_that.friendshipRequesterId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? username,  String? handle, @JsonKey(name: 'profile_visibility')  String profileVisibility, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'friendship_status')  FriendshipStatus? friendshipStatus, @JsonKey(name: 'friendship_requester_id')  String? friendshipRequesterId)  $default,) {final _that = this;
switch (_that) {
case _UserSearchResult():
return $default(_that.id,_that.username,_that.handle,_that.profileVisibility,_that.avatarUrl,_that.friendshipStatus,_that.friendshipRequesterId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? username,  String? handle, @JsonKey(name: 'profile_visibility')  String profileVisibility, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'friendship_status')  FriendshipStatus? friendshipStatus, @JsonKey(name: 'friendship_requester_id')  String? friendshipRequesterId)?  $default,) {final _that = this;
switch (_that) {
case _UserSearchResult() when $default != null:
return $default(_that.id,_that.username,_that.handle,_that.profileVisibility,_that.avatarUrl,_that.friendshipStatus,_that.friendshipRequesterId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSearchResult implements UserSearchResult {
  const _UserSearchResult({required this.id, this.username, this.handle, @JsonKey(name: 'profile_visibility') this.profileVisibility = 'public', @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'friendship_status') this.friendshipStatus, @JsonKey(name: 'friendship_requester_id') this.friendshipRequesterId});
  factory _UserSearchResult.fromJson(Map<String, dynamic> json) => _$UserSearchResultFromJson(json);

@override final  String id;
@override final  String? username;
@override final  String? handle;
@override@JsonKey(name: 'profile_visibility') final  String profileVisibility;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'friendship_status') final  FriendshipStatus? friendshipStatus;
@override@JsonKey(name: 'friendship_requester_id') final  String? friendshipRequesterId;

/// Create a copy of UserSearchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSearchResultCopyWith<_UserSearchResult> get copyWith => __$UserSearchResultCopyWithImpl<_UserSearchResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSearchResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSearchResult&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.handle, handle) || other.handle == handle)&&(identical(other.profileVisibility, profileVisibility) || other.profileVisibility == profileVisibility)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.friendshipStatus, friendshipStatus) || other.friendshipStatus == friendshipStatus)&&(identical(other.friendshipRequesterId, friendshipRequesterId) || other.friendshipRequesterId == friendshipRequesterId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,handle,profileVisibility,avatarUrl,friendshipStatus,friendshipRequesterId);

@override
String toString() {
  return 'UserSearchResult(id: $id, username: $username, handle: $handle, profileVisibility: $profileVisibility, avatarUrl: $avatarUrl, friendshipStatus: $friendshipStatus, friendshipRequesterId: $friendshipRequesterId)';
}


}

/// @nodoc
abstract mixin class _$UserSearchResultCopyWith<$Res> implements $UserSearchResultCopyWith<$Res> {
  factory _$UserSearchResultCopyWith(_UserSearchResult value, $Res Function(_UserSearchResult) _then) = __$UserSearchResultCopyWithImpl;
@override @useResult
$Res call({
 String id, String? username, String? handle,@JsonKey(name: 'profile_visibility') String profileVisibility,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'friendship_status') FriendshipStatus? friendshipStatus,@JsonKey(name: 'friendship_requester_id') String? friendshipRequesterId
});




}
/// @nodoc
class __$UserSearchResultCopyWithImpl<$Res>
    implements _$UserSearchResultCopyWith<$Res> {
  __$UserSearchResultCopyWithImpl(this._self, this._then);

  final _UserSearchResult _self;
  final $Res Function(_UserSearchResult) _then;

/// Create a copy of UserSearchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = freezed,Object? handle = freezed,Object? profileVisibility = null,Object? avatarUrl = freezed,Object? friendshipStatus = freezed,Object? friendshipRequesterId = freezed,}) {
  return _then(_UserSearchResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,handle: freezed == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String?,profileVisibility: null == profileVisibility ? _self.profileVisibility : profileVisibility // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,friendshipStatus: freezed == friendshipStatus ? _self.friendshipStatus : friendshipStatus // ignore: cast_nullable_to_non_nullable
as FriendshipStatus?,friendshipRequesterId: freezed == friendshipRequesterId ? _self.friendshipRequesterId : friendshipRequesterId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
