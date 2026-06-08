// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pit_stop.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$PitStop {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _parseGeography)
  LatLng get location => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'challenge_description')
  String? get challengeDescription => throw _privateConstructorUsedError;
  @JsonKey(name: 'radius_m')
  double get radiusM => throw _privateConstructorUsedError;

  /// Create a copy of PitStop
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PitStopCopyWith<PitStop> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PitStopCopyWith<$Res> {
  factory $PitStopCopyWith(PitStop value, $Res Function(PitStop) then) =
      _$PitStopCopyWithImpl<$Res, PitStop>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(fromJson: _parseGeography) LatLng location,
      String name,
      String type,
      @JsonKey(name: 'challenge_description') String? challengeDescription,
      @JsonKey(name: 'radius_m') double radiusM});
}

/// @nodoc
class _$PitStopCopyWithImpl<$Res, $Val extends PitStop>
    implements $PitStopCopyWith<$Res> {
  _$PitStopCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PitStop
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? location = null,
    Object? name = null,
    Object? type = null,
    Object? challengeDescription = freezed,
    Object? radiusM = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LatLng,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      challengeDescription: freezed == challengeDescription
          ? _value.challengeDescription
          : challengeDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      radiusM: null == radiusM
          ? _value.radiusM
          : radiusM // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PitStopImplCopyWith<$Res> implements $PitStopCopyWith<$Res> {
  factory _$$PitStopImplCopyWith(
          _$PitStopImpl value, $Res Function(_$PitStopImpl) then) =
      __$$PitStopImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(fromJson: _parseGeography) LatLng location,
      String name,
      String type,
      @JsonKey(name: 'challenge_description') String? challengeDescription,
      @JsonKey(name: 'radius_m') double radiusM});
}

/// @nodoc
class __$$PitStopImplCopyWithImpl<$Res>
    extends _$PitStopCopyWithImpl<$Res, _$PitStopImpl>
    implements _$$PitStopImplCopyWith<$Res> {
  __$$PitStopImplCopyWithImpl(
      _$PitStopImpl _value, $Res Function(_$PitStopImpl) _then)
      : super(_value, _then);

  /// Create a copy of PitStop
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? location = null,
    Object? name = null,
    Object? type = null,
    Object? challengeDescription = freezed,
    Object? radiusM = null,
  }) {
    return _then(_$PitStopImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      location: null == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as LatLng,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      challengeDescription: freezed == challengeDescription
          ? _value.challengeDescription
          : challengeDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      radiusM: null == radiusM
          ? _value.radiusM
          : radiusM // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class _$PitStopImpl implements _PitStop {
  const _$PitStopImpl(
      {required this.id,
      @JsonKey(fromJson: _parseGeography) required this.location,
      required this.name,
      this.type = 'casual',
      @JsonKey(name: 'challenge_description') this.challengeDescription,
      @JsonKey(name: 'radius_m')
      this.radiusM = AppConstants.pitStopCheckInRadiusMeters});

  @override
  final String id;
  @override
  @JsonKey(fromJson: _parseGeography)
  final LatLng location;
  @override
  final String name;
  @override
  @JsonKey()
  final String type;
  @override
  @JsonKey(name: 'challenge_description')
  final String? challengeDescription;
  @override
  @JsonKey(name: 'radius_m')
  final double radiusM;

  @override
  String toString() {
    return 'PitStop(id: $id, location: $location, name: $name, type: $type, challengeDescription: $challengeDescription, radiusM: $radiusM)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PitStopImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.challengeDescription, challengeDescription) ||
                other.challengeDescription == challengeDescription) &&
            (identical(other.radiusM, radiusM) || other.radiusM == radiusM));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, id, location, name, type, challengeDescription, radiusM);

  /// Create a copy of PitStop
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PitStopImplCopyWith<_$PitStopImpl> get copyWith =>
      __$$PitStopImplCopyWithImpl<_$PitStopImpl>(this, _$identity);
}

abstract class _PitStop implements PitStop {
  const factory _PitStop(
      {required final String id,
      @JsonKey(fromJson: _parseGeography) required final LatLng location,
      required final String name,
      final String type,
      @JsonKey(name: 'challenge_description')
      final String? challengeDescription,
      @JsonKey(name: 'radius_m') final double radiusM}) = _$PitStopImpl;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _parseGeography)
  LatLng get location;
  @override
  String get name;
  @override
  String get type;
  @override
  @JsonKey(name: 'challenge_description')
  String? get challengeDescription;
  @override
  @JsonKey(name: 'radius_m')
  double get radiusM;

  /// Create a copy of PitStop
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PitStopImplCopyWith<_$PitStopImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
