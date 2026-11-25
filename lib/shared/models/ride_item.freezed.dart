// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ride_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RideItem {

 String get id;@JsonKey(name: 'user_id') String? get userId; String? get name; String? get description;@JsonKey(name: 'distance_m') double get distanceM;@JsonKey(name: 'duration_s') int get durationS;@JsonKey(name: 'avg_speed_kmh') double get avgSpeedKmh;@JsonKey(name: 'max_speed_kmh') double get maxSpeedKmh;@JsonKey(name: 'elevation_gain_m') double get elevationGainM;@JsonKey(name: 'visibility') String get visibility;@JsonKey(name: 'is_public') bool get isPublic;@JsonKey(name: 'is_competition') bool get isCompetition; String get status;@JsonKey(name: 'beast_mode_triggered') bool get beastModeTriggered;@JsonKey(name: 'started_at') DateTime? get startedAt;@JsonKey(name: 'expires_at') DateTime? get expiresAt;@JsonKey(name: 'created_at') DateTime? get createdAt;
/// Create a copy of RideItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RideItemCopyWith<RideItem> get copyWith => _$RideItemCopyWithImpl<RideItem>(this as RideItem, _$identity);

  /// Serializes this RideItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RideItem&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.durationS, durationS) || other.durationS == durationS)&&(identical(other.avgSpeedKmh, avgSpeedKmh) || other.avgSpeedKmh == avgSpeedKmh)&&(identical(other.maxSpeedKmh, maxSpeedKmh) || other.maxSpeedKmh == maxSpeedKmh)&&(identical(other.elevationGainM, elevationGainM) || other.elevationGainM == elevationGainM)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.isCompetition, isCompetition) || other.isCompetition == isCompetition)&&(identical(other.status, status) || other.status == status)&&(identical(other.beastModeTriggered, beastModeTriggered) || other.beastModeTriggered == beastModeTriggered)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,name,description,distanceM,durationS,avgSpeedKmh,maxSpeedKmh,elevationGainM,visibility,isPublic,isCompetition,status,beastModeTriggered,startedAt,expiresAt,createdAt);

@override
String toString() {
  return 'RideItem(id: $id, userId: $userId, name: $name, description: $description, distanceM: $distanceM, durationS: $durationS, avgSpeedKmh: $avgSpeedKmh, maxSpeedKmh: $maxSpeedKmh, elevationGainM: $elevationGainM, visibility: $visibility, isPublic: $isPublic, isCompetition: $isCompetition, status: $status, beastModeTriggered: $beastModeTriggered, startedAt: $startedAt, expiresAt: $expiresAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $RideItemCopyWith<$Res>  {
  factory $RideItemCopyWith(RideItem value, $Res Function(RideItem) _then) = _$RideItemCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String? userId, String? name, String? description,@JsonKey(name: 'distance_m') double distanceM,@JsonKey(name: 'duration_s') int durationS,@JsonKey(name: 'avg_speed_kmh') double avgSpeedKmh,@JsonKey(name: 'max_speed_kmh') double maxSpeedKmh,@JsonKey(name: 'elevation_gain_m') double elevationGainM,@JsonKey(name: 'visibility') String visibility,@JsonKey(name: 'is_public') bool isPublic,@JsonKey(name: 'is_competition') bool isCompetition, String status,@JsonKey(name: 'beast_mode_triggered') bool beastModeTriggered,@JsonKey(name: 'started_at') DateTime? startedAt,@JsonKey(name: 'expires_at') DateTime? expiresAt,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class _$RideItemCopyWithImpl<$Res>
    implements $RideItemCopyWith<$Res> {
  _$RideItemCopyWithImpl(this._self, this._then);

  final RideItem _self;
  final $Res Function(RideItem) _then;

/// Create a copy of RideItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = freezed,Object? name = freezed,Object? description = freezed,Object? distanceM = null,Object? durationS = null,Object? avgSpeedKmh = null,Object? maxSpeedKmh = null,Object? elevationGainM = null,Object? visibility = null,Object? isPublic = null,Object? isCompetition = null,Object? status = null,Object? beastModeTriggered = null,Object? startedAt = freezed,Object? expiresAt = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,distanceM: null == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as int,avgSpeedKmh: null == avgSpeedKmh ? _self.avgSpeedKmh : avgSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,maxSpeedKmh: null == maxSpeedKmh ? _self.maxSpeedKmh : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,elevationGainM: null == elevationGainM ? _self.elevationGainM : elevationGainM // ignore: cast_nullable_to_non_nullable
as double,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,isPublic: null == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool,isCompetition: null == isCompetition ? _self.isCompetition : isCompetition // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,beastModeTriggered: null == beastModeTriggered ? _self.beastModeTriggered : beastModeTriggered // ignore: cast_nullable_to_non_nullable
as bool,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [RideItem].
extension RideItemPatterns on RideItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RideItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RideItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RideItem value)  $default,){
final _that = this;
switch (_that) {
case _RideItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RideItem value)?  $default,){
final _that = this;
switch (_that) {
case _RideItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String? userId,  String? name,  String? description, @JsonKey(name: 'distance_m')  double distanceM, @JsonKey(name: 'duration_s')  int durationS, @JsonKey(name: 'avg_speed_kmh')  double avgSpeedKmh, @JsonKey(name: 'max_speed_kmh')  double maxSpeedKmh, @JsonKey(name: 'elevation_gain_m')  double elevationGainM, @JsonKey(name: 'visibility')  String visibility, @JsonKey(name: 'is_public')  bool isPublic, @JsonKey(name: 'is_competition')  bool isCompetition,  String status, @JsonKey(name: 'beast_mode_triggered')  bool beastModeTriggered, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RideItem() when $default != null:
return $default(_that.id,_that.userId,_that.name,_that.description,_that.distanceM,_that.durationS,_that.avgSpeedKmh,_that.maxSpeedKmh,_that.elevationGainM,_that.visibility,_that.isPublic,_that.isCompetition,_that.status,_that.beastModeTriggered,_that.startedAt,_that.expiresAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String? userId,  String? name,  String? description, @JsonKey(name: 'distance_m')  double distanceM, @JsonKey(name: 'duration_s')  int durationS, @JsonKey(name: 'avg_speed_kmh')  double avgSpeedKmh, @JsonKey(name: 'max_speed_kmh')  double maxSpeedKmh, @JsonKey(name: 'elevation_gain_m')  double elevationGainM, @JsonKey(name: 'visibility')  String visibility, @JsonKey(name: 'is_public')  bool isPublic, @JsonKey(name: 'is_competition')  bool isCompetition,  String status, @JsonKey(name: 'beast_mode_triggered')  bool beastModeTriggered, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'created_at')  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _RideItem():
return $default(_that.id,_that.userId,_that.name,_that.description,_that.distanceM,_that.durationS,_that.avgSpeedKmh,_that.maxSpeedKmh,_that.elevationGainM,_that.visibility,_that.isPublic,_that.isCompetition,_that.status,_that.beastModeTriggered,_that.startedAt,_that.expiresAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String? userId,  String? name,  String? description, @JsonKey(name: 'distance_m')  double distanceM, @JsonKey(name: 'duration_s')  int durationS, @JsonKey(name: 'avg_speed_kmh')  double avgSpeedKmh, @JsonKey(name: 'max_speed_kmh')  double maxSpeedKmh, @JsonKey(name: 'elevation_gain_m')  double elevationGainM, @JsonKey(name: 'visibility')  String visibility, @JsonKey(name: 'is_public')  bool isPublic, @JsonKey(name: 'is_competition')  bool isCompetition,  String status, @JsonKey(name: 'beast_mode_triggered')  bool beastModeTriggered, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'created_at')  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _RideItem() when $default != null:
return $default(_that.id,_that.userId,_that.name,_that.description,_that.distanceM,_that.durationS,_that.avgSpeedKmh,_that.maxSpeedKmh,_that.elevationGainM,_that.visibility,_that.isPublic,_that.isCompetition,_that.status,_that.beastModeTriggered,_that.startedAt,_that.expiresAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RideItem implements RideItem {
  const _RideItem({required this.id, @JsonKey(name: 'user_id') this.userId, this.name, this.description, @JsonKey(name: 'distance_m') this.distanceM = 0.0, @JsonKey(name: 'duration_s') this.durationS = 0, @JsonKey(name: 'avg_speed_kmh') this.avgSpeedKmh = 0.0, @JsonKey(name: 'max_speed_kmh') this.maxSpeedKmh = 0.0, @JsonKey(name: 'elevation_gain_m') this.elevationGainM = 0.0, @JsonKey(name: 'visibility') this.visibility = 'only_me', @JsonKey(name: 'is_public') this.isPublic = false, @JsonKey(name: 'is_competition') this.isCompetition = false, this.status = 'casual', @JsonKey(name: 'beast_mode_triggered') this.beastModeTriggered = false, @JsonKey(name: 'started_at') this.startedAt, @JsonKey(name: 'expires_at') this.expiresAt, @JsonKey(name: 'created_at') this.createdAt});
  factory _RideItem.fromJson(Map<String, dynamic> json) => _$RideItemFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String? userId;
@override final  String? name;
@override final  String? description;
@override@JsonKey(name: 'distance_m') final  double distanceM;
@override@JsonKey(name: 'duration_s') final  int durationS;
@override@JsonKey(name: 'avg_speed_kmh') final  double avgSpeedKmh;
@override@JsonKey(name: 'max_speed_kmh') final  double maxSpeedKmh;
@override@JsonKey(name: 'elevation_gain_m') final  double elevationGainM;
@override@JsonKey(name: 'visibility') final  String visibility;
@override@JsonKey(name: 'is_public') final  bool isPublic;
@override@JsonKey(name: 'is_competition') final  bool isCompetition;
@override@JsonKey() final  String status;
@override@JsonKey(name: 'beast_mode_triggered') final  bool beastModeTriggered;
@override@JsonKey(name: 'started_at') final  DateTime? startedAt;
@override@JsonKey(name: 'expires_at') final  DateTime? expiresAt;
@override@JsonKey(name: 'created_at') final  DateTime? createdAt;

/// Create a copy of RideItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RideItemCopyWith<_RideItem> get copyWith => __$RideItemCopyWithImpl<_RideItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RideItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RideItem&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.durationS, durationS) || other.durationS == durationS)&&(identical(other.avgSpeedKmh, avgSpeedKmh) || other.avgSpeedKmh == avgSpeedKmh)&&(identical(other.maxSpeedKmh, maxSpeedKmh) || other.maxSpeedKmh == maxSpeedKmh)&&(identical(other.elevationGainM, elevationGainM) || other.elevationGainM == elevationGainM)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.isPublic, isPublic) || other.isPublic == isPublic)&&(identical(other.isCompetition, isCompetition) || other.isCompetition == isCompetition)&&(identical(other.status, status) || other.status == status)&&(identical(other.beastModeTriggered, beastModeTriggered) || other.beastModeTriggered == beastModeTriggered)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,name,description,distanceM,durationS,avgSpeedKmh,maxSpeedKmh,elevationGainM,visibility,isPublic,isCompetition,status,beastModeTriggered,startedAt,expiresAt,createdAt);

@override
String toString() {
  return 'RideItem(id: $id, userId: $userId, name: $name, description: $description, distanceM: $distanceM, durationS: $durationS, avgSpeedKmh: $avgSpeedKmh, maxSpeedKmh: $maxSpeedKmh, elevationGainM: $elevationGainM, visibility: $visibility, isPublic: $isPublic, isCompetition: $isCompetition, status: $status, beastModeTriggered: $beastModeTriggered, startedAt: $startedAt, expiresAt: $expiresAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$RideItemCopyWith<$Res> implements $RideItemCopyWith<$Res> {
  factory _$RideItemCopyWith(_RideItem value, $Res Function(_RideItem) _then) = __$RideItemCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String? userId, String? name, String? description,@JsonKey(name: 'distance_m') double distanceM,@JsonKey(name: 'duration_s') int durationS,@JsonKey(name: 'avg_speed_kmh') double avgSpeedKmh,@JsonKey(name: 'max_speed_kmh') double maxSpeedKmh,@JsonKey(name: 'elevation_gain_m') double elevationGainM,@JsonKey(name: 'visibility') String visibility,@JsonKey(name: 'is_public') bool isPublic,@JsonKey(name: 'is_competition') bool isCompetition, String status,@JsonKey(name: 'beast_mode_triggered') bool beastModeTriggered,@JsonKey(name: 'started_at') DateTime? startedAt,@JsonKey(name: 'expires_at') DateTime? expiresAt,@JsonKey(name: 'created_at') DateTime? createdAt
});




}
/// @nodoc
class __$RideItemCopyWithImpl<$Res>
    implements _$RideItemCopyWith<$Res> {
  __$RideItemCopyWithImpl(this._self, this._then);

  final _RideItem _self;
  final $Res Function(_RideItem) _then;

/// Create a copy of RideItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = freezed,Object? name = freezed,Object? description = freezed,Object? distanceM = null,Object? durationS = null,Object? avgSpeedKmh = null,Object? maxSpeedKmh = null,Object? elevationGainM = null,Object? visibility = null,Object? isPublic = null,Object? isCompetition = null,Object? status = null,Object? beastModeTriggered = null,Object? startedAt = freezed,Object? expiresAt = freezed,Object? createdAt = freezed,}) {
  return _then(_RideItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,distanceM: null == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as int,avgSpeedKmh: null == avgSpeedKmh ? _self.avgSpeedKmh : avgSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,maxSpeedKmh: null == maxSpeedKmh ? _self.maxSpeedKmh : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
as double,elevationGainM: null == elevationGainM ? _self.elevationGainM : elevationGainM // ignore: cast_nullable_to_non_nullable
as double,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,isPublic: null == isPublic ? _self.isPublic : isPublic // ignore: cast_nullable_to_non_nullable
as bool,isCompetition: null == isCompetition ? _self.isCompetition : isCompetition // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,beastModeTriggered: null == beastModeTriggered ? _self.beastModeTriggered : beastModeTriggered // ignore: cast_nullable_to_non_nullable
as bool,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
