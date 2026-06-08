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
  @JsonKey(name: 'display_name')
  String? get displayName => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'activity_type')
  String get activityType => throw _privateConstructorUsedError;
  @JsonKey(name: 'nation_id')
  String? get nationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'team_id')
  String? get teamId => throw _privateConstructorUsedError;
  @JsonKey(name: 'prisma_shards')
  int get prismaShards => throw _privateConstructorUsedError;
  @JsonKey(name: 'theme_preference')
  String get themePreference => throw _privateConstructorUsedError;
  @JsonKey(name: 'time_obfuscation_minutes')
  int get timeObfuscationMinutes => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_public_by_default')
  String get isPublicByDefault => throw _privateConstructorUsedError;
  @JsonKey(name: 'onboarding_complete')
  bool get onboardingComplete => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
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
      @JsonKey(name: 'display_name') String? displayName,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      @JsonKey(name: 'activity_type') String activityType,
      @JsonKey(name: 'nation_id') String? nationId,
      @JsonKey(name: 'team_id') String? teamId,
      @JsonKey(name: 'prisma_shards') int prismaShards,
      @JsonKey(name: 'theme_preference') String themePreference,
      @JsonKey(name: 'time_obfuscation_minutes') int timeObfuscationMinutes,
      @JsonKey(name: 'is_public_by_default') String isPublicByDefault,
      @JsonKey(name: 'onboarding_complete') bool onboardingComplete,
      @JsonKey(name: 'created_at') DateTime? createdAt});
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
              as String,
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
      @JsonKey(name: 'display_name') String? displayName,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      @JsonKey(name: 'activity_type') String activityType,
      @JsonKey(name: 'nation_id') String? nationId,
      @JsonKey(name: 'team_id') String? teamId,
      @JsonKey(name: 'prisma_shards') int prismaShards,
      @JsonKey(name: 'theme_preference') String themePreference,
      @JsonKey(name: 'time_obfuscation_minutes') int timeObfuscationMinutes,
      @JsonKey(name: 'is_public_by_default') String isPublicByDefault,
      @JsonKey(name: 'onboarding_complete') bool onboardingComplete,
      @JsonKey(name: 'created_at') DateTime? createdAt});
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
              as String,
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
      @JsonKey(name: 'display_name') this.displayName,
      @JsonKey(name: 'avatar_url') this.avatarUrl,
      @JsonKey(name: 'activity_type') this.activityType = 'bike',
      @JsonKey(name: 'nation_id') this.nationId,
      @JsonKey(name: 'team_id') this.teamId,
      @JsonKey(name: 'prisma_shards') this.prismaShards = 0,
      @JsonKey(name: 'theme_preference') this.themePreference = 'auto',
      @JsonKey(name: 'time_obfuscation_minutes')
      this.timeObfuscationMinutes = 30,
      @JsonKey(name: 'is_public_by_default')
      this.isPublicByDefault = 'ask_every_time',
      @JsonKey(name: 'onboarding_complete') this.onboardingComplete = false,
      @JsonKey(name: 'created_at') this.createdAt});

  factory _$ProfileImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'display_name')
  final String? displayName;
  @override
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;
  @override
  @JsonKey(name: 'activity_type')
  final String activityType;
  @override
  @JsonKey(name: 'nation_id')
  final String? nationId;
  @override
  @JsonKey(name: 'team_id')
  final String? teamId;
  @override
  @JsonKey(name: 'prisma_shards')
  final int prismaShards;
  @override
  @JsonKey(name: 'theme_preference')
  final String themePreference;
  @override
  @JsonKey(name: 'time_obfuscation_minutes')
  final int timeObfuscationMinutes;
  @override
  @JsonKey(name: 'is_public_by_default')
  final String isPublicByDefault;
  @override
  @JsonKey(name: 'onboarding_complete')
  final bool onboardingComplete;
  @override
  @JsonKey(name: 'created_at')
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
      @JsonKey(name: 'display_name') final String? displayName,
      @JsonKey(name: 'avatar_url') final String? avatarUrl,
      @JsonKey(name: 'activity_type') final String activityType,
      @JsonKey(name: 'nation_id') final String? nationId,
      @JsonKey(name: 'team_id') final String? teamId,
      @JsonKey(name: 'prisma_shards') final int prismaShards,
      @JsonKey(name: 'theme_preference') final String themePreference,
      @JsonKey(name: 'time_obfuscation_minutes')
      final int timeObfuscationMinutes,
      @JsonKey(name: 'is_public_by_default') final String isPublicByDefault,
      @JsonKey(name: 'onboarding_complete') final bool onboardingComplete,
      @JsonKey(name: 'created_at') final DateTime? createdAt}) = _$ProfileImpl;

  factory _Profile.fromJson(Map<String, dynamic> json) = _$ProfileImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'display_name')
  String? get displayName;
  @override
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl;
  @override
  @JsonKey(name: 'activity_type')
  String get activityType;
  @override
  @JsonKey(name: 'nation_id')
  String? get nationId;
  @override
  @JsonKey(name: 'team_id')
  String? get teamId;
  @override
  @JsonKey(name: 'prisma_shards')
  int get prismaShards;
  @override
  @JsonKey(name: 'theme_preference')
  String get themePreference;
  @override
  @JsonKey(name: 'time_obfuscation_minutes')
  int get timeObfuscationMinutes;
  @override
  @JsonKey(name: 'is_public_by_default')
  String get isPublicByDefault;
  @override
  @JsonKey(name: 'onboarding_complete')
  bool get onboardingComplete;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of Profile
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProfileImplCopyWith<_$ProfileImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
