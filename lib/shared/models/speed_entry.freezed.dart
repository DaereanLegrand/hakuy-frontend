// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'speed_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SpeedEntry {

 DateTime get timestamp; double get speed;
/// Create a copy of SpeedEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeedEntryCopyWith<SpeedEntry> get copyWith => _$SpeedEntryCopyWithImpl<SpeedEntry>(this as SpeedEntry, _$identity);

  /// Serializes this SpeedEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpeedEntry&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.speed, speed) || other.speed == speed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,timestamp,speed);

@override
String toString() {
  return 'SpeedEntry(timestamp: $timestamp, speed: $speed)';
}


}

/// @nodoc
abstract mixin class $SpeedEntryCopyWith<$Res>  {
  factory $SpeedEntryCopyWith(SpeedEntry value, $Res Function(SpeedEntry) _then) = _$SpeedEntryCopyWithImpl;
@useResult
$Res call({
 DateTime timestamp, double speed
});




}
/// @nodoc
class _$SpeedEntryCopyWithImpl<$Res>
    implements $SpeedEntryCopyWith<$Res> {
  _$SpeedEntryCopyWithImpl(this._self, this._then);

  final SpeedEntry _self;
  final $Res Function(SpeedEntry) _then;

/// Create a copy of SpeedEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? timestamp = null,Object? speed = null,}) {
  return _then(_self.copyWith(
timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SpeedEntry].
extension SpeedEntryPatterns on SpeedEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpeedEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpeedEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpeedEntry value)  $default,){
final _that = this;
switch (_that) {
case _SpeedEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpeedEntry value)?  $default,){
final _that = this;
switch (_that) {
case _SpeedEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime timestamp,  double speed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpeedEntry() when $default != null:
return $default(_that.timestamp,_that.speed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime timestamp,  double speed)  $default,) {final _that = this;
switch (_that) {
case _SpeedEntry():
return $default(_that.timestamp,_that.speed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime timestamp,  double speed)?  $default,) {final _that = this;
switch (_that) {
case _SpeedEntry() when $default != null:
return $default(_that.timestamp,_that.speed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpeedEntry implements SpeedEntry {
  const _SpeedEntry({required this.timestamp, required this.speed});
  factory _SpeedEntry.fromJson(Map<String, dynamic> json) => _$SpeedEntryFromJson(json);

@override final  DateTime timestamp;
@override final  double speed;

/// Create a copy of SpeedEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpeedEntryCopyWith<_SpeedEntry> get copyWith => __$SpeedEntryCopyWithImpl<_SpeedEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpeedEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpeedEntry&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.speed, speed) || other.speed == speed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,timestamp,speed);

@override
String toString() {
  return 'SpeedEntry(timestamp: $timestamp, speed: $speed)';
}


}

/// @nodoc
abstract mixin class _$SpeedEntryCopyWith<$Res> implements $SpeedEntryCopyWith<$Res> {
  factory _$SpeedEntryCopyWith(_SpeedEntry value, $Res Function(_SpeedEntry) _then) = __$SpeedEntryCopyWithImpl;
@override @useResult
$Res call({
 DateTime timestamp, double speed
});




}
/// @nodoc
class __$SpeedEntryCopyWithImpl<$Res>
    implements _$SpeedEntryCopyWith<$Res> {
  __$SpeedEntryCopyWithImpl(this._self, this._then);

  final _SpeedEntry _self;
  final $Res Function(_SpeedEntry) _then;

/// Create a copy of SpeedEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? timestamp = null,Object? speed = null,}) {
  return _then(_SpeedEntry(
timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
