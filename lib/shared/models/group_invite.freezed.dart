// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'group_invite.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

GroupInvite _$GroupInviteFromJson(Map<String, dynamic> json) {
  return _GroupInvite.fromJson(json);
}

/// @nodoc
mixin _$GroupInvite {
  @JsonKey(name: 'id')
  String get membershipId => throw _privateConstructorUsedError;
  @JsonKey(name: 'group_id')
  String get groupId => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  @JsonKey(name: 'group_name')
  String? get groupName => throw _privateConstructorUsedError;

  /// Serializes this GroupInvite to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupInvite
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupInviteCopyWith<GroupInvite> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupInviteCopyWith<$Res> {
  factory $GroupInviteCopyWith(
          GroupInvite value, $Res Function(GroupInvite) then) =
      _$GroupInviteCopyWithImpl<$Res, GroupInvite>;
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String membershipId,
      @JsonKey(name: 'group_id') String groupId,
      String role,
      @JsonKey(name: 'group_name') String? groupName});
}

/// @nodoc
class _$GroupInviteCopyWithImpl<$Res, $Val extends GroupInvite>
    implements $GroupInviteCopyWith<$Res> {
  _$GroupInviteCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupInvite
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? membershipId = null,
    Object? groupId = null,
    Object? role = null,
    Object? groupName = freezed,
  }) {
    return _then(_value.copyWith(
      membershipId: null == membershipId
          ? _value.membershipId
          : membershipId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      groupName: freezed == groupName
          ? _value.groupName
          : groupName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GroupInviteImplCopyWith<$Res>
    implements $GroupInviteCopyWith<$Res> {
  factory _$$GroupInviteImplCopyWith(
          _$GroupInviteImpl value, $Res Function(_$GroupInviteImpl) then) =
      __$$GroupInviteImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'id') String membershipId,
      @JsonKey(name: 'group_id') String groupId,
      String role,
      @JsonKey(name: 'group_name') String? groupName});
}

/// @nodoc
class __$$GroupInviteImplCopyWithImpl<$Res>
    extends _$GroupInviteCopyWithImpl<$Res, _$GroupInviteImpl>
    implements _$$GroupInviteImplCopyWith<$Res> {
  __$$GroupInviteImplCopyWithImpl(
      _$GroupInviteImpl _value, $Res Function(_$GroupInviteImpl) _then)
      : super(_value, _then);

  /// Create a copy of GroupInvite
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? membershipId = null,
    Object? groupId = null,
    Object? role = null,
    Object? groupName = freezed,
  }) {
    return _then(_$GroupInviteImpl(
      membershipId: null == membershipId
          ? _value.membershipId
          : membershipId // ignore: cast_nullable_to_non_nullable
              as String,
      groupId: null == groupId
          ? _value.groupId
          : groupId // ignore: cast_nullable_to_non_nullable
              as String,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      groupName: freezed == groupName
          ? _value.groupName
          : groupName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupInviteImpl implements _GroupInvite {
  const _$GroupInviteImpl(
      {@JsonKey(name: 'id') required this.membershipId,
      @JsonKey(name: 'group_id') required this.groupId,
      this.role = 'member',
      @JsonKey(name: 'group_name') this.groupName});

  factory _$GroupInviteImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupInviteImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final String membershipId;
  @override
  @JsonKey(name: 'group_id')
  final String groupId;
  @override
  @JsonKey()
  final String role;
  @override
  @JsonKey(name: 'group_name')
  final String? groupName;

  @override
  String toString() {
    return 'GroupInvite(membershipId: $membershipId, groupId: $groupId, role: $role, groupName: $groupName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupInviteImpl &&
            (identical(other.membershipId, membershipId) ||
                other.membershipId == membershipId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.groupName, groupName) ||
                other.groupName == groupName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, membershipId, groupId, role, groupName);

  /// Create a copy of GroupInvite
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupInviteImplCopyWith<_$GroupInviteImpl> get copyWith =>
      __$$GroupInviteImplCopyWithImpl<_$GroupInviteImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupInviteImplToJson(
      this,
    );
  }
}

abstract class _GroupInvite implements GroupInvite {
  const factory _GroupInvite(
          {@JsonKey(name: 'id') required final String membershipId,
          @JsonKey(name: 'group_id') required final String groupId,
          final String role,
          @JsonKey(name: 'group_name') final String? groupName}) =
      _$GroupInviteImpl;

  factory _GroupInvite.fromJson(Map<String, dynamic> json) =
      _$GroupInviteImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  String get membershipId;
  @override
  @JsonKey(name: 'group_id')
  String get groupId;
  @override
  String get role;
  @override
  @JsonKey(name: 'group_name')
  String? get groupName;

  /// Create a copy of GroupInvite
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupInviteImplCopyWith<_$GroupInviteImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
