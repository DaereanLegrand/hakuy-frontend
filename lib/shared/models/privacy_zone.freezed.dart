// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'privacy_zone.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrivacyZone {

 String get id; String get name; double get latitude; double get longitude;@JsonKey(name: 'radius_m') double get radiusM;@JsonKey(name: 'is_active') bool get isActive;
/// Create a copy of PrivacyZone
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrivacyZoneCopyWith<PrivacyZone> get copyWith => _$PrivacyZoneCopyWithImpl<PrivacyZone>(this as PrivacyZone, _$identity);

  /// Serializes this PrivacyZone to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrivacyZone&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.radiusM, radiusM) || other.radiusM == radiusM)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,latitude,longitude,radiusM,isActive);

@override
String toString() {
  return 'PrivacyZone(id: $id, name: $name, latitude: $latitude, longitude: $longitude, radiusM: $radiusM, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $PrivacyZoneCopyWith<$Res>  {
  factory $PrivacyZoneCopyWith(PrivacyZone value, $Res Function(PrivacyZone) _then) = _$PrivacyZoneCopyWithImpl;
@useResult
$Res call({
 String id, String name, double latitude, double longitude,@JsonKey(name: 'radius_m') double radiusM,@JsonKey(name: 'is_active') bool isActive
});




}
/// @nodoc
class _$PrivacyZoneCopyWithImpl<$Res>
    implements $PrivacyZoneCopyWith<$Res> {
  _$PrivacyZoneCopyWithImpl(this._self, this._then);

  final PrivacyZone _self;
  final $Res Function(PrivacyZone) _then;

/// Create a copy of PrivacyZone
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? latitude = null,Object? longitude = null,Object? radiusM = null,Object? isActive = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,radiusM: null == radiusM ? _self.radiusM : radiusM // ignore: cast_nullable_to_non_nullable
as double,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PrivacyZone].
extension PrivacyZonePatterns on PrivacyZone {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrivacyZone value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrivacyZone() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrivacyZone value)  $default,){
final _that = this;
switch (_that) {
case _PrivacyZone():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrivacyZone value)?  $default,){
final _that = this;
switch (_that) {
case _PrivacyZone() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double latitude,  double longitude, @JsonKey(name: 'radius_m')  double radiusM, @JsonKey(name: 'is_active')  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrivacyZone() when $default != null:
return $default(_that.id,_that.name,_that.latitude,_that.longitude,_that.radiusM,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double latitude,  double longitude, @JsonKey(name: 'radius_m')  double radiusM, @JsonKey(name: 'is_active')  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _PrivacyZone():
return $default(_that.id,_that.name,_that.latitude,_that.longitude,_that.radiusM,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double latitude,  double longitude, @JsonKey(name: 'radius_m')  double radiusM, @JsonKey(name: 'is_active')  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _PrivacyZone() when $default != null:
return $default(_that.id,_that.name,_that.latitude,_that.longitude,_that.radiusM,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PrivacyZone implements PrivacyZone {
  const _PrivacyZone({required this.id, required this.name, required this.latitude, required this.longitude, @JsonKey(name: 'radius_m') this.radiusM = 100.0, @JsonKey(name: 'is_active') this.isActive = true});
  factory _PrivacyZone.fromJson(Map<String, dynamic> json) => _$PrivacyZoneFromJson(json);

@override final  String id;
@override final  String name;
@override final  double latitude;
@override final  double longitude;
@override@JsonKey(name: 'radius_m') final  double radiusM;
@override@JsonKey(name: 'is_active') final  bool isActive;

/// Create a copy of PrivacyZone
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrivacyZoneCopyWith<_PrivacyZone> get copyWith => __$PrivacyZoneCopyWithImpl<_PrivacyZone>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrivacyZoneToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrivacyZone&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.radiusM, radiusM) || other.radiusM == radiusM)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,latitude,longitude,radiusM,isActive);

@override
String toString() {
  return 'PrivacyZone(id: $id, name: $name, latitude: $latitude, longitude: $longitude, radiusM: $radiusM, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$PrivacyZoneCopyWith<$Res> implements $PrivacyZoneCopyWith<$Res> {
  factory _$PrivacyZoneCopyWith(_PrivacyZone value, $Res Function(_PrivacyZone) _then) = __$PrivacyZoneCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double latitude, double longitude,@JsonKey(name: 'radius_m') double radiusM,@JsonKey(name: 'is_active') bool isActive
});




}
/// @nodoc
class __$PrivacyZoneCopyWithImpl<$Res>
    implements _$PrivacyZoneCopyWith<$Res> {
  __$PrivacyZoneCopyWithImpl(this._self, this._then);

  final _PrivacyZone _self;
  final $Res Function(_PrivacyZone) _then;

/// Create a copy of PrivacyZone
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? latitude = null,Object? longitude = null,Object? radiusM = null,Object? isActive = null,}) {
  return _then(_PrivacyZone(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,radiusM: null == radiusM ? _self.radiusM : radiusM // ignore: cast_nullable_to_non_nullable
as double,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
