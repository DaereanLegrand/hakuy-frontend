// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Profile {

 String get id;@JsonKey(name: 'display_name') String? get displayName;@JsonKey(name: 'handle') String? get handle;@JsonKey(name: 'profile_visibility') String get profileVisibility;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'activity_type') String get activityType;@JsonKey(name: 'nation_id') String? get nationId;@JsonKey(name: 'team_id') String? get teamId;@JsonKey(name: 'prisma_shards') int get prismaShards;@JsonKey(name: 'theme_preference') String get themePreference;@JsonKey(name: 'time_obfuscation_minutes') int get timeObfuscationMinutes;@JsonKey(name: 'default_visibility') String get defaultVisibility;@JsonKey(name: 'onboarding_complete') bool get onboardingComplete;@JsonKey(name: 'created_at') DateTime? get createdAt;
/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileCopyWith<Profile> get copyWith => _$ProfileCopyWithImpl<Profile>(this as Profile, _$identity);

  /// Serializes this Profile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Profile&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.handle, handle) || other.handle == handle)&&(identical(other.profileVisibility, profileVisibility) || other.profileVisibility == profileVisibility)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.activityType, activityType) || other.activityType == activityType)&&(identical(other.nationId, nationId) || other.nationId == nationId)&&(identical(other.teamId, teamId) || other.teamId == teamId)&&(identical(other.prismaShards, prismaShards) || other.prismaShards == prismaShards)&&(identical(other.themePreference, themePreference) || other.themePreference == themePreference)&&(identical(other.timeObfuscationMinutes, timeObfuscationMinutes) || other.timeObfuscationMinutes == timeObfuscationMinutes)&&(identical(other.defaultVisibility, defaultVisibility) || other.defaultVisibility == defaultVisibility)&&(identical(other.onboardingComplete, onboardingComplete) || other.onboardingComplete == onboardingComplete)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,displayName,handle,profileVisibility,avatarUrl,activityType,nationId,teamId,prismaShards,themePreference,timeObfuscationMinutes,defaultVisibility,onboardingComplete,createdAt);

@override
String toString() {
  return 'Profile(id: $id, displayName: $displayName, handle: $handle, profileVisibility: $profileVisibility, avatarUrl: $avatarUrl, activityType: $activityType, nationId: $nationId, teamId: $teamId, prismaShards: $prismaShards, themePreference: $themePreference, timeObfuscationMinutes: $timeObfuscationMinutes, defaultVisibility: $defaultVisibility, onboardingComplete: $onboardingComplete, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ProfileCopyWith<$Res>  {
  factory $ProfileCopyWith(Profile value, $Res Function(Profile) _then) = _$ProfileCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'display_name') String? displayName,@JsonKey(name: 'handle') String? handle,@JsonKey(name: 'profile_visibility') String profileVisibility,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'activity_type') String activityType,@JsonKey(name: 'nation_id') String? nationId,@JsonKey(name: 'team_id') String? teamId,@JsonKey(name: 'prisma_shards') int prismaShards,@JsonKey(name: 'theme_preference') String themePreference,@JsonKey(name: 'time_obfuscation_minutes') int timeObfuscationMinutes,@JsonKey(name: 'default_visibility') String defaultVisibility,@JsonKey(name: 'onboarding_complete') bool onboardingComplete,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class _$ProfileCopyWithImpl<$Res>
    implements $ProfileCopyWith<$Res> {
  _$ProfileCopyWithImpl(this._self, this._then);

  final Profile _self;
  final $Res Function(Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? displayName = freezed,Object? handle = freezed,Object? profileVisibility = null,Object? avatarUrl = freezed,Object? activityType = null,Object? nationId = freezed,Object? teamId = freezed,Object? prismaShards = null,Object? themePreference = null,Object? timeObfuscationMinutes = null,Object? defaultVisibility = null,Object? onboardingComplete = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,handle: freezed == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String?,profileVisibility: null == profileVisibility ? _self.profileVisibility : profileVisibility // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,activityType: null == activityType ? _self.activityType : activityType // ignore: cast_nullable_to_non_nullable
as String,nationId: freezed == nationId ? _self.nationId : nationId // ignore: cast_nullable_to_non_nullable
as String?,teamId: freezed == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as String?,prismaShards: null == prismaShards ? _self.prismaShards : prismaShards // ignore: cast_nullable_to_non_nullable
as int,themePreference: null == themePreference ? _self.themePreference : themePreference // ignore: cast_nullable_to_non_nullable
as String,timeObfuscationMinutes: null == timeObfuscationMinutes ? _self.timeObfuscationMinutes : timeObfuscationMinutes // ignore: cast_nullable_to_non_nullable
as int,defaultVisibility: null == defaultVisibility ? _self.defaultVisibility : defaultVisibility // ignore: cast_nullable_to_non_nullable
as String,onboardingComplete: null == onboardingComplete ? _self.onboardingComplete : onboardingComplete // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Profile].
extension ProfilePatterns on Profile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Profile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Profile value)  $default,){
final _that = this;
switch (_that) {
case _Profile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Profile value)?  $default,){
final _that = this;
switch (_that) {
case _Profile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'display_name')  String? displayName, @JsonKey(name: 'handle')  String? handle, @JsonKey(name: 'profile_visibility')  String profileVisibility, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'activity_type')  String activityType, @JsonKey(name: 'nation_id')  String? nationId, @JsonKey(name: 'team_id')  String? teamId, @JsonKey(name: 'prisma_shards')  int prismaShards, @JsonKey(name: 'theme_preference')  String themePreference, @JsonKey(name: 'time_obfuscation_minutes')  int timeObfuscationMinutes, @JsonKey(name: 'default_visibility')  String defaultVisibility, @JsonKey(name: 'onboarding_complete')  bool onboardingComplete, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.id,_that.displayName,_that.handle,_that.profileVisibility,_that.avatarUrl,_that.activityType,_that.nationId,_that.teamId,_that.prismaShards,_that.themePreference,_that.timeObfuscationMinutes,_that.defaultVisibility,_that.onboardingComplete,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'display_name')  String? displayName, @JsonKey(name: 'handle')  String? handle, @JsonKey(name: 'profile_visibility')  String profileVisibility, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'activity_type')  String activityType, @JsonKey(name: 'nation_id')  String? nationId, @JsonKey(name: 'team_id')  String? teamId, @JsonKey(name: 'prisma_shards')  int prismaShards, @JsonKey(name: 'theme_preference')  String themePreference, @JsonKey(name: 'time_obfuscation_minutes')  int timeObfuscationMinutes, @JsonKey(name: 'default_visibility')  String defaultVisibility, @JsonKey(name: 'onboarding_complete')  bool onboardingComplete, @JsonKey(name: 'created_at')  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Profile():
return $default(_that.id,_that.displayName,_that.handle,_that.profileVisibility,_that.avatarUrl,_that.activityType,_that.nationId,_that.teamId,_that.prismaShards,_that.themePreference,_that.timeObfuscationMinutes,_that.defaultVisibility,_that.onboardingComplete,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'display_name')  String? displayName, @JsonKey(name: 'handle')  String? handle, @JsonKey(name: 'profile_visibility')  String profileVisibility, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'activity_type')  String activityType, @JsonKey(name: 'nation_id')  String? nationId, @JsonKey(name: 'team_id')  String? teamId, @JsonKey(name: 'prisma_shards')  int prismaShards, @JsonKey(name: 'theme_preference')  String themePreference, @JsonKey(name: 'time_obfuscation_minutes')  int timeObfuscationMinutes, @JsonKey(name: 'default_visibility')  String defaultVisibility, @JsonKey(name: 'onboarding_complete')  bool onboardingComplete, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Profile() when $default != null:
return $default(_that.id,_that.displayName,_that.handle,_that.profileVisibility,_that.avatarUrl,_that.activityType,_that.nationId,_that.teamId,_that.prismaShards,_that.themePreference,_that.timeObfuscationMinutes,_that.defaultVisibility,_that.onboardingComplete,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Profile implements Profile {
  const _Profile({required this.id, @JsonKey(name: 'display_name') this.displayName, @JsonKey(name: 'handle') this.handle, @JsonKey(name: 'profile_visibility') this.profileVisibility = 'only_me', @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'activity_type') this.activityType = 'bike', @JsonKey(name: 'nation_id') this.nationId, @JsonKey(name: 'team_id') this.teamId, @JsonKey(name: 'prisma_shards') this.prismaShards = 0, @JsonKey(name: 'theme_preference') this.themePreference = 'auto', @JsonKey(name: 'time_obfuscation_minutes') this.timeObfuscationMinutes = 30, @JsonKey(name: 'default_visibility') this.defaultVisibility = 'only_me', @JsonKey(name: 'onboarding_complete') this.onboardingComplete = false, @JsonKey(name: 'created_at') this.createdAt});
  factory _Profile.fromJson(Map<String, dynamic> json) => _$ProfileFromJson(json);

@override final  String id;
@override@JsonKey(name: 'display_name') final  String? displayName;
@override@JsonKey(name: 'handle') final  String? handle;
@override@JsonKey(name: 'profile_visibility') final  String profileVisibility;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'activity_type') final  String activityType;
@override@JsonKey(name: 'nation_id') final  String? nationId;
@override@JsonKey(name: 'team_id') final  String? teamId;
@override@JsonKey(name: 'prisma_shards') final  int prismaShards;
@override@JsonKey(name: 'theme_preference') final  String themePreference;
@override@JsonKey(name: 'time_obfuscation_minutes') final  int timeObfuscationMinutes;
@override@JsonKey(name: 'default_visibility') final  String defaultVisibility;
@override@JsonKey(name: 'onboarding_complete') final  bool onboardingComplete;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileCopyWith<_Profile> get copyWith => __$ProfileCopyWithImpl<_Profile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Profile&&(identical(other.id, id) || other.id == id)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.handle, handle) || other.handle == handle)&&(identical(other.profileVisibility, profileVisibility) || other.profileVisibility == profileVisibility)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.activityType, activityType) || other.activityType == activityType)&&(identical(other.nationId, nationId) || other.nationId == nationId)&&(identical(other.teamId, teamId) || other.teamId == teamId)&&(identical(other.prismaShards, prismaShards) || other.prismaShards == prismaShards)&&(identical(other.themePreference, themePreference) || other.themePreference == themePreference)&&(identical(other.timeObfuscationMinutes, timeObfuscationMinutes) || other.timeObfuscationMinutes == timeObfuscationMinutes)&&(identical(other.defaultVisibility, defaultVisibility) || other.defaultVisibility == defaultVisibility)&&(identical(other.onboardingComplete, onboardingComplete) || other.onboardingComplete == onboardingComplete)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,displayName,handle,profileVisibility,avatarUrl,activityType,nationId,teamId,prismaShards,themePreference,timeObfuscationMinutes,defaultVisibility,onboardingComplete,createdAt);

@override
String toString() {
  return 'Profile(id: $id, displayName: $displayName, handle: $handle, profileVisibility: $profileVisibility, avatarUrl: $avatarUrl, activityType: $activityType, nationId: $nationId, teamId: $teamId, prismaShards: $prismaShards, themePreference: $themePreference, timeObfuscationMinutes: $timeObfuscationMinutes, defaultVisibility: $defaultVisibility, onboardingComplete: $onboardingComplete, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ProfileCopyWith<$Res> implements $ProfileCopyWith<$Res> {
  factory _$ProfileCopyWith(_Profile value, $Res Function(_Profile) _then) = __$ProfileCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'display_name') String? displayName,@JsonKey(name: 'handle') String? handle,@JsonKey(name: 'profile_visibility') String profileVisibility,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'activity_type') String activityType,@JsonKey(name: 'nation_id') String? nationId,@JsonKey(name: 'team_id') String? teamId,@JsonKey(name: 'prisma_shards') int prismaShards,@JsonKey(name: 'theme_preference') String themePreference,@JsonKey(name: 'time_obfuscation_minutes') int timeObfuscationMinutes,@JsonKey(name: 'default_visibility') String defaultVisibility,@JsonKey(name: 'onboarding_complete') bool onboardingComplete,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class __$ProfileCopyWithImpl<$Res>
    implements _$ProfileCopyWith<$Res> {
  __$ProfileCopyWithImpl(this._self, this._then);

  final _Profile _self;
  final $Res Function(_Profile) _then;

/// Create a copy of Profile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? displayName = freezed,Object? handle = freezed,Object? profileVisibility = null,Object? avatarUrl = freezed,Object? activityType = null,Object? nationId = freezed,Object? teamId = freezed,Object? prismaShards = null,Object? themePreference = null,Object? timeObfuscationMinutes = null,Object? defaultVisibility = null,Object? onboardingComplete = null,Object? createdAt = freezed,}) {
  return _then(_Profile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,handle: freezed == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String?,profileVisibility: null == profileVisibility ? _self.profileVisibility : profileVisibility // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,activityType: null == activityType ? _self.activityType : activityType // ignore: cast_nullable_to_non_nullable
as String,nationId: freezed == nationId ? _self.nationId : nationId // ignore: cast_nullable_to_non_nullable
as String?,teamId: freezed == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as String?,prismaShards: null == prismaShards ? _self.prismaShards : prismaShards // ignore: cast_nullable_to_non_nullable
as int,themePreference: null == themePreference ? _self.themePreference : themePreference // ignore: cast_nullable_to_non_nullable
as String,timeObfuscationMinutes: null == timeObfuscationMinutes ? _self.timeObfuscationMinutes : timeObfuscationMinutes // ignore: cast_nullable_to_non_nullable
as int,defaultVisibility: null == defaultVisibility ? _self.defaultVisibility : defaultVisibility // ignore: cast_nullable_to_non_nullable
as String,onboardingComplete: null == onboardingComplete ? _self.onboardingComplete : onboardingComplete // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
