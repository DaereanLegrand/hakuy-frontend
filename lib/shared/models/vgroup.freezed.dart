// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vgroup.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

VGroup _$VGroupFromJson(Map<String, dynamic> json) {
  return _VGroup.fromJson(json);
}

/// @nodoc
mixin _$VGroup {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'cover_url')
  String? get coverUrl => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_by_user_id')
  String get createdByUserId => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'my_role')
  String? get myRole => throw _privateConstructorUsedError;

  /// Serializes this VGroup to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VGroupCopyWith<VGroup> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VGroupCopyWith<$Res> {
  factory $VGroupCopyWith(VGroup value, $Res Function(VGroup) then) =
      _$VGroupCopyWithImpl<$Res, VGroup>;
  @useResult
  $Res call(
      {String id,
      String name,
      String? description,
      @JsonKey(name: 'cover_url') String? coverUrl,
      @JsonKey(name: 'created_by_user_id') String createdByUserId,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt,
      @JsonKey(name: 'my_role') String? myRole});
}

/// @nodoc
class _$VGroupCopyWithImpl<$Res, $Val extends VGroup>
    implements $VGroupCopyWith<$Res> {
  _$VGroupCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? coverUrl = freezed,
    Object? createdByUserId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? myRole = freezed,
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
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      coverUrl: freezed == coverUrl
          ? _value.coverUrl
          : coverUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      createdByUserId: null == createdByUserId
          ? _value.createdByUserId
          : createdByUserId // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      myRole: freezed == myRole
          ? _value.myRole
          : myRole // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$VGroupImplCopyWith<$Res> implements $VGroupCopyWith<$Res> {
  factory _$$VGroupImplCopyWith(
          _$VGroupImpl value, $Res Function(_$VGroupImpl) then) =
      __$$VGroupImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String? description,
      @JsonKey(name: 'cover_url') String? coverUrl,
      @JsonKey(name: 'created_by_user_id') String createdByUserId,
      @JsonKey(name: 'created_at') DateTime createdAt,
      @JsonKey(name: 'updated_at') DateTime updatedAt,
      @JsonKey(name: 'my_role') String? myRole});
}

/// @nodoc
class __$$VGroupImplCopyWithImpl<$Res>
    extends _$VGroupCopyWithImpl<$Res, _$VGroupImpl>
    implements _$$VGroupImplCopyWith<$Res> {
  __$$VGroupImplCopyWithImpl(
      _$VGroupImpl _value, $Res Function(_$VGroupImpl) _then)
      : super(_value, _then);

  /// Create a copy of VGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? coverUrl = freezed,
    Object? createdByUserId = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? myRole = freezed,
  }) {
    return _then(_$VGroupImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      coverUrl: freezed == coverUrl
          ? _value.coverUrl
          : coverUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      createdByUserId: null == createdByUserId
          ? _value.createdByUserId
          : createdByUserId // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      myRole: freezed == myRole
          ? _value.myRole
          : myRole // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$VGroupImpl implements _VGroup {
  const _$VGroupImpl(
      {required this.id,
      required this.name,
      this.description,
      @JsonKey(name: 'cover_url') this.coverUrl,
      @JsonKey(name: 'created_by_user_id') required this.createdByUserId,
      @JsonKey(name: 'created_at') required this.createdAt,
      @JsonKey(name: 'updated_at') required this.updatedAt,
      @JsonKey(name: 'my_role') this.myRole});

  factory _$VGroupImpl.fromJson(Map<String, dynamic> json) =>
      _$$VGroupImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  @JsonKey(name: 'cover_url')
  final String? coverUrl;
  @override
  @JsonKey(name: 'created_by_user_id')
  final String createdByUserId;
  @override
  @JsonKey(name: 'created_at')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final DateTime updatedAt;
  @override
  @JsonKey(name: 'my_role')
  final String? myRole;

  @override
  String toString() {
    return 'VGroup(id: $id, name: $name, description: $description, coverUrl: $coverUrl, createdByUserId: $createdByUserId, createdAt: $createdAt, updatedAt: $updatedAt, myRole: $myRole)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VGroupImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.coverUrl, coverUrl) ||
                other.coverUrl == coverUrl) &&
            (identical(other.createdByUserId, createdByUserId) ||
                other.createdByUserId == createdByUserId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.myRole, myRole) || other.myRole == myRole));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, description, coverUrl,
      createdByUserId, createdAt, updatedAt, myRole);

  /// Create a copy of VGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VGroupImplCopyWith<_$VGroupImpl> get copyWith =>
      __$$VGroupImplCopyWithImpl<_$VGroupImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VGroupImplToJson(
      this,
    );
  }
}

abstract class _VGroup implements VGroup {
  const factory _VGroup(
      {required final String id,
      required final String name,
      final String? description,
      @JsonKey(name: 'cover_url') final String? coverUrl,
      @JsonKey(name: 'created_by_user_id')
      required final String createdByUserId,
      @JsonKey(name: 'created_at') required final DateTime createdAt,
      @JsonKey(name: 'updated_at') required final DateTime updatedAt,
      @JsonKey(name: 'my_role') final String? myRole}) = _$VGroupImpl;

  factory _VGroup.fromJson(Map<String, dynamic> json) = _$VGroupImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  @JsonKey(name: 'cover_url')
  String? get coverUrl;
  @override
  @JsonKey(name: 'created_by_user_id')
  String get createdByUserId;
  @override
  @JsonKey(name: 'created_at')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  DateTime get updatedAt;
  @override
  @JsonKey(name: 'my_role')
  String? get myRole;

  /// Create a copy of VGroup
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VGroupImplCopyWith<_$VGroupImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
