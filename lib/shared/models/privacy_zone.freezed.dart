// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'privacy_zone.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PrivacyZone _$PrivacyZoneFromJson(Map<String, dynamic> json) {
  return _PrivacyZone.fromJson(json);
}

/// @nodoc
mixin _$PrivacyZone {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'radius_m')
  double get radiusM => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this PrivacyZone to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrivacyZone
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrivacyZoneCopyWith<PrivacyZone> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrivacyZoneCopyWith<$Res> {
  factory $PrivacyZoneCopyWith(
          PrivacyZone value, $Res Function(PrivacyZone) then) =
      _$PrivacyZoneCopyWithImpl<$Res, PrivacyZone>;
  @useResult
  $Res call(
      {String id,
      String name,
      double latitude,
      double longitude,
      @JsonKey(name: 'radius_m') double radiusM,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class _$PrivacyZoneCopyWithImpl<$Res, $Val extends PrivacyZone>
    implements $PrivacyZoneCopyWith<$Res> {
  _$PrivacyZoneCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrivacyZone
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? radiusM = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      radiusM: null == radiusM
          ? _value.radiusM
          : radiusM // ignore: cast_nullable_to_non_nullable
              as double,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PrivacyZoneImplCopyWith<$Res>
    implements $PrivacyZoneCopyWith<$Res> {
  factory _$$PrivacyZoneImplCopyWith(
          _$PrivacyZoneImpl value, $Res Function(_$PrivacyZoneImpl) then) =
      __$$PrivacyZoneImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      double latitude,
      double longitude,
      @JsonKey(name: 'radius_m') double radiusM,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class __$$PrivacyZoneImplCopyWithImpl<$Res>
    extends _$PrivacyZoneCopyWithImpl<$Res, _$PrivacyZoneImpl>
    implements _$$PrivacyZoneImplCopyWith<$Res> {
  __$$PrivacyZoneImplCopyWithImpl(
      _$PrivacyZoneImpl _value, $Res Function(_$PrivacyZoneImpl) _then)
      : super(_value, _then);

  /// Create a copy of PrivacyZone
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? radiusM = null,
    Object? isActive = null,
  }) {
    return _then(_$PrivacyZoneImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      radiusM: null == radiusM
          ? _value.radiusM
          : radiusM // ignore: cast_nullable_to_non_nullable
              as double,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PrivacyZoneImpl implements _PrivacyZone {
  const _$PrivacyZoneImpl(
      {required this.id,
      required this.name,
      required this.latitude,
      required this.longitude,
      @JsonKey(name: 'radius_m') this.radiusM = 100.0,
      @JsonKey(name: 'is_active') this.isActive = true});

  factory _$PrivacyZoneImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrivacyZoneImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  @JsonKey(name: 'radius_m')
  final double radiusM;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;

  @override
  String toString() {
    return 'PrivacyZone(id: $id, name: $name, latitude: $latitude, longitude: $longitude, radiusM: $radiusM, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrivacyZoneImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.radiusM, radiusM) || other.radiusM == radiusM) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, latitude, longitude, radiusM, isActive);

  /// Create a copy of PrivacyZone
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrivacyZoneImplCopyWith<_$PrivacyZoneImpl> get copyWith =>
      __$$PrivacyZoneImplCopyWithImpl<_$PrivacyZoneImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrivacyZoneImplToJson(
      this,
    );
  }
}

abstract class _PrivacyZone implements PrivacyZone {
  const factory _PrivacyZone(
      {required final String id,
      required final String name,
      required final double latitude,
      required final double longitude,
      @JsonKey(name: 'radius_m') final double radiusM,
      @JsonKey(name: 'is_active') final bool isActive}) = _$PrivacyZoneImpl;

  factory _PrivacyZone.fromJson(Map<String, dynamic> json) =
      _$PrivacyZoneImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  @JsonKey(name: 'radius_m')
  double get radiusM;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;

  /// Create a copy of PrivacyZone
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrivacyZoneImplCopyWith<_$PrivacyZoneImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
