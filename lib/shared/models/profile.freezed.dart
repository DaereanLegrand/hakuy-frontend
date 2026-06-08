// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Profile _$ProfileFromJson(Map<String, dynamic> json) {
  return _Profile.fromJson(json);
}

/// @nodoc
mixin _$Profile {
  String get id => throw _privateConstructorUsedError;
  String? get displayName => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;
  String get activityType => throw _privateConstructorUsedError;
  String? get nationId => throw _privateConstructorUsedError;
  String? get teamId => throw _privateConstructorUsedError;
  int get prismaShards => throw _privateConstructorUsedError;
  String get themePreference => throw _privateConstructorUsedError;
  int get timeObfuscationMinutes => throw _privateConstructorUsedError;
  bool get isPublicByDefault => throw _privateConstructorUsedError;
  bool get onboardingComplete => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Profile to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Profile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProfileCopyWith<Profile> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileCopyWith<$Res> {
  factory $ProfileCopyWith(Profile value, $Res Function(Profile) then) =
      _$ProfileCopyWithImpl<$Res, Profile>;
  @useResult
  $Res call(
      {String id,
      String? displayName,
      String? avatarUrl,
      String activityType,
      String? nationId,
      String? teamId,
      int prismaShards,
      String themePreference,
      int timeObfuscationMinutes,
      bool isPublicByDefault,
      bool onboardingComplete,
      DateTime? createdAt});
}

/// @nodoc
class _$ProfileCopyWithImpl<$Res, $Val extends Profile>
    implements $ProfileCopyWith<$Res> {
  _$ProfileCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Profile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = freezed,
    Object? avatarUrl = freezed,
    Object? activityType = null,
    Object? nationId = freezed,
    Object? teamId = freezed,
    Object? prismaShards = null,
    Object? themePreference = null,
    Object? timeObfuscationMinutes = null,
    Object? isPublicByDefault = null,
    Object? onboardingComplete = null,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      activityType: null == activityType
          ? _value.activityType
          : activityType // ignore: cast_nullable_to_non_nullable
              as String,
      nationId: freezed == nationId
          ? _value.nationId
          : nationId // ignore: cast_nullable_to_non_nullable
              as String?,
      teamId: freezed == teamId
          ? _value.teamId
          : teamId // ignore: cast_nullable_to_non_nullable
              as String?,
      prismaShards: null == prismaShards
          ? _value.prismaShards
          : prismaShards // ignore: cast_nullable_to_non_nullable
              as int,
      themePreference: null == themePreference
          ? _value.themePreference
          : themePreference // ignore: cast_nullable_to_non_nullable
              as String,
      timeObfuscationMinutes: null == timeObfuscationMinutes
          ? _value.timeObfuscationMinutes
          : timeObfuscationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      isPublicByDefault: null == isPublicByDefault
          ? _value.isPublicByDefault
          : isPublicByDefault // ignore: cast_nullable_to_non_nullable
              as bool,
      onboardingComplete: null == onboardingComplete
          ? _value.onboardingComplete
          : onboardingComplete // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfileImplCopyWith<$Res> implements $ProfileCopyWith<$Res> {
  factory _$$ProfileImplCopyWith(
          _$ProfileImpl value, $Res Function(_$ProfileImpl) then) =
      __$$ProfileImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String? displayName,
      String? avatarUrl,
      String activityType,
      String? nationId,
      String? teamId,
      int prismaShards,
      String themePreference,
      int timeObfuscationMinutes,
      bool isPublicByDefault,
      bool onboardingComplete,
      DateTime? createdAt});
}

/// @nodoc
class __$$ProfileImplCopyWithImpl<$Res>
    extends _$ProfileCopyWithImpl<$Res, _$ProfileImpl>
    implements _$$ProfileImplCopyWith<$Res> {
  __$$ProfileImplCopyWithImpl(
      _$ProfileImpl _value, $Res Function(_$ProfileImpl) _then)
      : super(_value, _then);

  /// Create a copy of Profile
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? displayName = freezed,
    Object? avatarUrl = freezed,
    Object? activityType = null,
    Object? nationId = freezed,
    Object? teamId = freezed,
    Object? prismaShards = null,
    Object? themePreference = null,
    Object? timeObfuscationMinutes = null,
    Object? isPublicByDefault = null,
    Object? onboardingComplete = null,
    Object? createdAt = freezed,
  }) {
    return _then(_$ProfileImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      displayName: freezed == displayName
          ? _value.displayName
          : displayName // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      activityType: null == activityType
          ? _value.activityType
          : activityType // ignore: cast_nullable_to_non_nullable
              as String,
      nationId: freezed == nationId
          ? _value.nationId
          : nationId // ignore: cast_nullable_to_non_nullable
              as String?,
      teamId: freezed == teamId
          ? _value.teamId
          : teamId // ignore: cast_nullable_to_non_nullable
              as String?,
      prismaShards: null == prismaShards
          ? _value.prismaShards
          : prismaShards // ignore: cast_nullable_to_non_nullable
              as int,
      themePreference: null == themePreference
          ? _value.themePreference
          : themePreference // ignore: cast_nullable_to_non_nullable
              as String,
      timeObfuscationMinutes: null == timeObfuscationMinutes
          ? _value.timeObfuscationMinutes
          : timeObfuscationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      isPublicByDefault: null == isPublicByDefault
          ? _value.isPublicByDefault
          : isPublicByDefault // ignore: cast_nullable_to_non_nullable
              as bool,
      onboardingComplete: null == onboardingComplete
          ? _value.onboardingComplete
          : onboardingComplete // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProfileImpl implements _Profile {
  const _$ProfileImpl(
      {required this.id,
      this.displayName,
      this.avatarUrl,
      this.activityType = 'bike',
      this.nationId,
      this.teamId,
      this.prismaShards = 0,
      this.themePreference = 'auto',
      this.timeObfuscationMinutes = 30,
      this.isPublicByDefault = false,
      this.onboardingComplete = false,
      this.createdAt});

  factory _$ProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileImplFromJson(json);

  @override
  final String id;
  @override
  final String? displayName;
  @override
  final String? avatarUrl;
  @override
  @JsonKey()
  final String activityType;
  @override
  final String? nationId;
  @override
  final String? teamId;
  @override
  @JsonKey()
  final int prismaShards;
  @override
  @JsonKey()
  final String themePreference;
  @override
  @JsonKey()
  final int timeObfuscationMinutes;
  @override
  @JsonKey()
  final bool isPublicByDefault;
  @override
  @JsonKey()
  final bool onboardingComplete;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'Profile(id: $id, displayName: $displayName, avatarUrl: $avatarUrl, activityType: $activityType, nationId: $nationId, teamId: $teamId, prismaShards: $prismaShards, themePreference: $themePreference, timeObfuscationMinutes: $timeObfuscationMinutes, isPublicByDefault: $isPublicByDefault, onboardingComplete: $onboardingComplete, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.displayName, displayName) ||
                other.displayName == displayName) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            (identical(other.activityType, activityType) ||
                other.activityType == activityType) &&
            (identical(other.nationId, nationId) ||
                other.nationId == nationId) &&
            (identical(other.teamId, teamId) || other.teamId == teamId) &&
            (identical(other.prismaShards, prismaShards) ||
                other.prismaShards == prismaShards) &&
            (identical(other.themePreference, themePreference) ||
                other.themePreference == themePreference) &&
            (identical(other.timeObfuscationMinutes, timeObfuscationMinutes) ||
                other.timeObfuscationMinutes == timeObfuscationMinutes) &&
            (identical(other.isPublicByDefault, isPublicByDefault) ||
                other.isPublicByDefault == isPublicByDefault) &&
            (identical(other.onboardingComplete, onboardingComplete) ||
                other.onboardingComplete == onboardingComplete) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      displayName,
      avatarUrl,
      activityType,
      nationId,
      teamId,
      prismaShards,
      themePreference,
      timeObfuscationMinutes,
      isPublicByDefault,
      onboardingComplete,
      createdAt);

  /// Create a copy of Profile
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileImplCopyWith<_$ProfileImpl> get copyWith =>
      __$$ProfileImplCopyWithImpl<_$ProfileImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileImplToJson(
      this,
    );
  }
}

abstract class _Profile implements Profile {
  const factory _Profile(
      {required final String id,
      final String? displayName,
      final String? avatarUrl,
      final String activityType,
      final String? nationId,
      final String? teamId,
      final int prismaShards,
      final String themePreference,
      final int timeObfuscationMinutes,
      final bool isPublicByDefault,
      final bool onboardingComplete,
      final DateTime? createdAt}) = _$ProfileImpl;

  factory _Profile.fromJson(Map<String, dynamic> json) = _$ProfileImpl.fromJson;

  @override
  String get id;
  @override
  String? get displayName;
  @override
  String? get avatarUrl;
  @override
  String get activityType;
  @override
  String? get nationId;
  @override
  String? get teamId;
  @override
  int get prismaShards;
  @override
  String get themePreference;
  @override
  int get timeObfuscationMinutes;
  @override
  bool get isPublicByDefault;
  @override
  bool get onboardingComplete;
  @override
  DateTime? get createdAt;

  /// Create a copy of Profile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProfileImplCopyWith<_$ProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
