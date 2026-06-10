// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'speed_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SpeedEntry _$SpeedEntryFromJson(Map<String, dynamic> json) {
  return _SpeedEntry.fromJson(json);
}

/// @nodoc
mixin _$SpeedEntry {
  DateTime get timestamp => throw _privateConstructorUsedError;
  double get speed => throw _privateConstructorUsedError;

  /// Serializes this SpeedEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpeedEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpeedEntryCopyWith<SpeedEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpeedEntryCopyWith<$Res> {
  factory $SpeedEntryCopyWith(
          SpeedEntry value, $Res Function(SpeedEntry) then) =
      _$SpeedEntryCopyWithImpl<$Res, SpeedEntry>;
  @useResult
  $Res call({DateTime timestamp, double speed});
}

/// @nodoc
class _$SpeedEntryCopyWithImpl<$Res, $Val extends SpeedEntry>
    implements $SpeedEntryCopyWith<$Res> {
  _$SpeedEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpeedEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? speed = null,
  }) {
    return _then(_value.copyWith(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      speed: null == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SpeedEntryImplCopyWith<$Res>
    implements $SpeedEntryCopyWith<$Res> {
  factory _$$SpeedEntryImplCopyWith(
          _$SpeedEntryImpl value, $Res Function(_$SpeedEntryImpl) then) =
      __$$SpeedEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime timestamp, double speed});
}

/// @nodoc
class __$$SpeedEntryImplCopyWithImpl<$Res>
    extends _$SpeedEntryCopyWithImpl<$Res, _$SpeedEntryImpl>
    implements _$$SpeedEntryImplCopyWith<$Res> {
  __$$SpeedEntryImplCopyWithImpl(
      _$SpeedEntryImpl _value, $Res Function(_$SpeedEntryImpl) _then)
      : super(_value, _then);

  /// Create a copy of SpeedEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timestamp = null,
    Object? speed = null,
  }) {
    return _then(_$SpeedEntryImpl(
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
      speed: null == speed
          ? _value.speed
          : speed // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SpeedEntryImpl implements _SpeedEntry {
  const _$SpeedEntryImpl({required this.timestamp, required this.speed});

  factory _$SpeedEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpeedEntryImplFromJson(json);

  @override
  final DateTime timestamp;
  @override
  final double speed;

  @override
  String toString() {
    return 'SpeedEntry(timestamp: $timestamp, speed: $speed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpeedEntryImpl &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.speed, speed) || other.speed == speed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, timestamp, speed);

  /// Create a copy of SpeedEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpeedEntryImplCopyWith<_$SpeedEntryImpl> get copyWith =>
      __$$SpeedEntryImplCopyWithImpl<_$SpeedEntryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SpeedEntryImplToJson(
      this,
    );
  }
}

abstract class _SpeedEntry implements SpeedEntry {
  const factory _SpeedEntry(
      {required final DateTime timestamp,
      required final double speed}) = _$SpeedEntryImpl;

  factory _SpeedEntry.fromJson(Map<String, dynamic> json) =
      _$SpeedEntryImpl.fromJson;

  @override
  DateTime get timestamp;
  @override
  double get speed;

  /// Create a copy of SpeedEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpeedEntryImplCopyWith<_$SpeedEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
