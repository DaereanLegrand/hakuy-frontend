// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ride_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RideItem _$RideItemFromJson(Map<String, dynamic> json) {
  return _RideItem.fromJson(json);
}

/// @nodoc
mixin _$RideItem {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  String? get userId => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'distance_m')
  double get distanceM => throw _privateConstructorUsedError;
  @JsonKey(name: 'duration_s')
  int get durationS => throw _privateConstructorUsedError;
  @JsonKey(name: 'avg_speed_kmh')
  double get avgSpeedKmh => throw _privateConstructorUsedError;
  @JsonKey(name: 'max_speed_kmh')
  double get maxSpeedKmh => throw _privateConstructorUsedError;
  @JsonKey(name: 'elevation_gain_m')
  double get elevationGainM => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_public')
  bool get isPublic => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_competition')
  bool get isCompetition => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'beast_mode_triggered')
  bool get beastModeTriggered => throw _privateConstructorUsedError;
  @JsonKey(name: 'started_at')
  DateTime? get startedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'expires_at')
  DateTime? get expiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this RideItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RideItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RideItemCopyWith<RideItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RideItemCopyWith<$Res> {
  factory $RideItemCopyWith(RideItem value, $Res Function(RideItem) then) =
      _$RideItemCopyWithImpl<$Res, RideItem>;
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String? userId,
      String? name,
      String? description,
      @JsonKey(name: 'distance_m') double distanceM,
      @JsonKey(name: 'duration_s') int durationS,
      @JsonKey(name: 'avg_speed_kmh') double avgSpeedKmh,
      @JsonKey(name: 'max_speed_kmh') double maxSpeedKmh,
      @JsonKey(name: 'elevation_gain_m') double elevationGainM,
      @JsonKey(name: 'is_public') bool isPublic,
      @JsonKey(name: 'is_competition') bool isCompetition,
      String status,
      @JsonKey(name: 'beast_mode_triggered') bool beastModeTriggered,
      @JsonKey(name: 'started_at') DateTime? startedAt,
      @JsonKey(name: 'expires_at') DateTime? expiresAt,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class _$RideItemCopyWithImpl<$Res, $Val extends RideItem>
    implements $RideItemCopyWith<$Res> {
  _$RideItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RideItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = freezed,
    Object? name = freezed,
    Object? description = freezed,
    Object? distanceM = null,
    Object? durationS = null,
    Object? avgSpeedKmh = null,
    Object? maxSpeedKmh = null,
    Object? elevationGainM = null,
    Object? isPublic = null,
    Object? isCompetition = null,
    Object? status = null,
    Object? beastModeTriggered = null,
    Object? startedAt = freezed,
    Object? expiresAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      distanceM: null == distanceM
          ? _value.distanceM
          : distanceM // ignore: cast_nullable_to_non_nullable
              as double,
      durationS: null == durationS
          ? _value.durationS
          : durationS // ignore: cast_nullable_to_non_nullable
              as int,
      avgSpeedKmh: null == avgSpeedKmh
          ? _value.avgSpeedKmh
          : avgSpeedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      maxSpeedKmh: null == maxSpeedKmh
          ? _value.maxSpeedKmh
          : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      elevationGainM: null == elevationGainM
          ? _value.elevationGainM
          : elevationGainM // ignore: cast_nullable_to_non_nullable
              as double,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
      isCompetition: null == isCompetition
          ? _value.isCompetition
          : isCompetition // ignore: cast_nullable_to_non_nullable
              as bool,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      beastModeTriggered: null == beastModeTriggered
          ? _value.beastModeTriggered
          : beastModeTriggered // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RideItemImplCopyWith<$Res>
    implements $RideItemCopyWith<$Res> {
  factory _$$RideItemImplCopyWith(
          _$RideItemImpl value, $Res Function(_$RideItemImpl) then) =
      __$$RideItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      @JsonKey(name: 'user_id') String? userId,
      String? name,
      String? description,
      @JsonKey(name: 'distance_m') double distanceM,
      @JsonKey(name: 'duration_s') int durationS,
      @JsonKey(name: 'avg_speed_kmh') double avgSpeedKmh,
      @JsonKey(name: 'max_speed_kmh') double maxSpeedKmh,
      @JsonKey(name: 'elevation_gain_m') double elevationGainM,
      @JsonKey(name: 'is_public') bool isPublic,
      @JsonKey(name: 'is_competition') bool isCompetition,
      String status,
      @JsonKey(name: 'beast_mode_triggered') bool beastModeTriggered,
      @JsonKey(name: 'started_at') DateTime? startedAt,
      @JsonKey(name: 'expires_at') DateTime? expiresAt,
      @JsonKey(name: 'created_at') DateTime? createdAt});
}

/// @nodoc
class __$$RideItemImplCopyWithImpl<$Res>
    extends _$RideItemCopyWithImpl<$Res, _$RideItemImpl>
    implements _$$RideItemImplCopyWith<$Res> {
  __$$RideItemImplCopyWithImpl(
      _$RideItemImpl _value, $Res Function(_$RideItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of RideItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = freezed,
    Object? name = freezed,
    Object? description = freezed,
    Object? distanceM = null,
    Object? durationS = null,
    Object? avgSpeedKmh = null,
    Object? maxSpeedKmh = null,
    Object? elevationGainM = null,
    Object? isPublic = null,
    Object? isCompetition = null,
    Object? status = null,
    Object? beastModeTriggered = null,
    Object? startedAt = freezed,
    Object? expiresAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$RideItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      distanceM: null == distanceM
          ? _value.distanceM
          : distanceM // ignore: cast_nullable_to_non_nullable
              as double,
      durationS: null == durationS
          ? _value.durationS
          : durationS // ignore: cast_nullable_to_non_nullable
              as int,
      avgSpeedKmh: null == avgSpeedKmh
          ? _value.avgSpeedKmh
          : avgSpeedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      maxSpeedKmh: null == maxSpeedKmh
          ? _value.maxSpeedKmh
          : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
              as double,
      elevationGainM: null == elevationGainM
          ? _value.elevationGainM
          : elevationGainM // ignore: cast_nullable_to_non_nullable
              as double,
      isPublic: null == isPublic
          ? _value.isPublic
          : isPublic // ignore: cast_nullable_to_non_nullable
              as bool,
      isCompetition: null == isCompetition
          ? _value.isCompetition
          : isCompetition // ignore: cast_nullable_to_non_nullable
              as bool,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      beastModeTriggered: null == beastModeTriggered
          ? _value.beastModeTriggered
          : beastModeTriggered // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RideItemImpl implements _RideItem {
  const _$RideItemImpl(
      {required this.id,
      @JsonKey(name: 'user_id') this.userId,
      this.name,
      this.description,
      @JsonKey(name: 'distance_m') this.distanceM = 0.0,
      @JsonKey(name: 'duration_s') this.durationS = 0,
      @JsonKey(name: 'avg_speed_kmh') this.avgSpeedKmh = 0.0,
      @JsonKey(name: 'max_speed_kmh') this.maxSpeedKmh = 0.0,
      @JsonKey(name: 'elevation_gain_m') this.elevationGainM = 0.0,
      @JsonKey(name: 'is_public') this.isPublic = false,
      @JsonKey(name: 'is_competition') this.isCompetition = false,
      this.status = 'casual',
      @JsonKey(name: 'beast_mode_triggered') this.beastModeTriggered = false,
      @JsonKey(name: 'started_at') this.startedAt,
      @JsonKey(name: 'expires_at') this.expiresAt,
      @JsonKey(name: 'created_at') this.createdAt});

  factory _$RideItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$RideItemImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'user_id')
  final String? userId;
  @override
  final String? name;
  @override
  final String? description;
  @override
  @JsonKey(name: 'distance_m')
  final double distanceM;
  @override
  @JsonKey(name: 'duration_s')
  final int durationS;
  @override
  @JsonKey(name: 'avg_speed_kmh')
  final double avgSpeedKmh;
  @override
  @JsonKey(name: 'max_speed_kmh')
  final double maxSpeedKmh;
  @override
  @JsonKey(name: 'elevation_gain_m')
  final double elevationGainM;
  @override
  @JsonKey(name: 'is_public')
  final bool isPublic;
  @override
  @JsonKey(name: 'is_competition')
  final bool isCompetition;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey(name: 'beast_mode_triggered')
  final bool beastModeTriggered;
  @override
  @JsonKey(name: 'started_at')
  final DateTime? startedAt;
  @override
  @JsonKey(name: 'expires_at')
  final DateTime? expiresAt;
  @override
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @override
  String toString() {
    return 'RideItem(id: $id, userId: $userId, name: $name, description: $description, distanceM: $distanceM, durationS: $durationS, avgSpeedKmh: $avgSpeedKmh, maxSpeedKmh: $maxSpeedKmh, elevationGainM: $elevationGainM, isPublic: $isPublic, isCompetition: $isCompetition, status: $status, beastModeTriggered: $beastModeTriggered, startedAt: $startedAt, expiresAt: $expiresAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RideItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.distanceM, distanceM) ||
                other.distanceM == distanceM) &&
            (identical(other.durationS, durationS) ||
                other.durationS == durationS) &&
            (identical(other.avgSpeedKmh, avgSpeedKmh) ||
                other.avgSpeedKmh == avgSpeedKmh) &&
            (identical(other.maxSpeedKmh, maxSpeedKmh) ||
                other.maxSpeedKmh == maxSpeedKmh) &&
            (identical(other.elevationGainM, elevationGainM) ||
                other.elevationGainM == elevationGainM) &&
            (identical(other.isPublic, isPublic) ||
                other.isPublic == isPublic) &&
            (identical(other.isCompetition, isCompetition) ||
                other.isCompetition == isCompetition) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.beastModeTriggered, beastModeTriggered) ||
                other.beastModeTriggered == beastModeTriggered) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      name,
      description,
      distanceM,
      durationS,
      avgSpeedKmh,
      maxSpeedKmh,
      elevationGainM,
      isPublic,
      isCompetition,
      status,
      beastModeTriggered,
      startedAt,
      expiresAt,
      createdAt);

  /// Create a copy of RideItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RideItemImplCopyWith<_$RideItemImpl> get copyWith =>
      __$$RideItemImplCopyWithImpl<_$RideItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RideItemImplToJson(
      this,
    );
  }
}

abstract class _RideItem implements RideItem {
  const factory _RideItem(
      {required final String id,
      @JsonKey(name: 'user_id') final String? userId,
      final String? name,
      final String? description,
      @JsonKey(name: 'distance_m') final double distanceM,
      @JsonKey(name: 'duration_s') final int durationS,
      @JsonKey(name: 'avg_speed_kmh') final double avgSpeedKmh,
      @JsonKey(name: 'max_speed_kmh') final double maxSpeedKmh,
      @JsonKey(name: 'elevation_gain_m') final double elevationGainM,
      @JsonKey(name: 'is_public') final bool isPublic,
      @JsonKey(name: 'is_competition') final bool isCompetition,
      final String status,
      @JsonKey(name: 'beast_mode_triggered') final bool beastModeTriggered,
      @JsonKey(name: 'started_at') final DateTime? startedAt,
      @JsonKey(name: 'expires_at') final DateTime? expiresAt,
      @JsonKey(name: 'created_at') final DateTime? createdAt}) = _$RideItemImpl;

  factory _RideItem.fromJson(Map<String, dynamic> json) =
      _$RideItemImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'user_id')
  String? get userId;
  @override
  String? get name;
  @override
  String? get description;
  @override
  @JsonKey(name: 'distance_m')
  double get distanceM;
  @override
  @JsonKey(name: 'duration_s')
  int get durationS;
  @override
  @JsonKey(name: 'avg_speed_kmh')
  double get avgSpeedKmh;
  @override
  @JsonKey(name: 'max_speed_kmh')
  double get maxSpeedKmh;
  @override
  @JsonKey(name: 'elevation_gain_m')
  double get elevationGainM;
  @override
  @JsonKey(name: 'is_public')
  bool get isPublic;
  @override
  @JsonKey(name: 'is_competition')
  bool get isCompetition;
  @override
  String get status;
  @override
  @JsonKey(name: 'beast_mode_triggered')
  bool get beastModeTriggered;
  @override
  @JsonKey(name: 'started_at')
  DateTime? get startedAt;
  @override
  @JsonKey(name: 'expires_at')
  DateTime? get expiresAt;
  @override
  @JsonKey(name: 'created_at')
  DateTime? get createdAt;

  /// Create a copy of RideItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RideItemImplCopyWith<_$RideItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
