// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

WorkspaceModel _$WorkspaceModelFromJson(Map<String, dynamic> json) {
  return _WorkspaceModel.fromJson(json);
}

/// @nodoc
mixin _$WorkspaceModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get logoUrl => throw _privateConstructorUsedError;
  String get ownerId => throw _privateConstructorUsedError;
  Map<String, WorkspaceRole> get members => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get plan => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $WorkspaceModelCopyWith<WorkspaceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkspaceModelCopyWith<$Res> {
  factory $WorkspaceModelCopyWith(
          WorkspaceModel value, $Res Function(WorkspaceModel) then) =
      _$WorkspaceModelCopyWithImpl<$Res, WorkspaceModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String? logoUrl,
      String ownerId,
      Map<String, WorkspaceRole> members,
      DateTime createdAt,
      String plan});
}

/// @nodoc
class _$WorkspaceModelCopyWithImpl<$Res, $Val extends WorkspaceModel>
    implements $WorkspaceModelCopyWith<$Res> {
  _$WorkspaceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? logoUrl = freezed,
    Object? ownerId = null,
    Object? members = null,
    Object? createdAt = null,
    Object? plan = null,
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
      logoUrl: freezed == logoUrl
          ? _value.logoUrl
          : logoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      members: null == members
          ? _value.members
          : members // ignore: cast_nullable_to_non_nullable
              as Map<String, WorkspaceRole>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      plan: null == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkspaceModelImplCopyWith<$Res>
    implements $WorkspaceModelCopyWith<$Res> {
  factory _$$WorkspaceModelImplCopyWith(_$WorkspaceModelImpl value,
          $Res Function(_$WorkspaceModelImpl) then) =
      __$$WorkspaceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String? logoUrl,
      String ownerId,
      Map<String, WorkspaceRole> members,
      DateTime createdAt,
      String plan});
}

/// @nodoc
class __$$WorkspaceModelImplCopyWithImpl<$Res>
    extends _$WorkspaceModelCopyWithImpl<$Res, _$WorkspaceModelImpl>
    implements _$$WorkspaceModelImplCopyWith<$Res> {
  __$$WorkspaceModelImplCopyWithImpl(
      _$WorkspaceModelImpl _value, $Res Function(_$WorkspaceModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? logoUrl = freezed,
    Object? ownerId = null,
    Object? members = null,
    Object? createdAt = null,
    Object? plan = null,
  }) {
    return _then(_$WorkspaceModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      logoUrl: freezed == logoUrl
          ? _value.logoUrl
          : logoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      ownerId: null == ownerId
          ? _value.ownerId
          : ownerId // ignore: cast_nullable_to_non_nullable
              as String,
      members: null == members
          ? _value._members
          : members // ignore: cast_nullable_to_non_nullable
              as Map<String, WorkspaceRole>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      plan: null == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkspaceModelImpl implements _WorkspaceModel {
  const _$WorkspaceModelImpl(
      {required this.id,
      required this.name,
      this.logoUrl,
      required this.ownerId,
      required final Map<String, WorkspaceRole> members,
      required this.createdAt,
      this.plan = 'free'})
      : _members = members;

  factory _$WorkspaceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkspaceModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? logoUrl;
  @override
  final String ownerId;
  final Map<String, WorkspaceRole> _members;
  @override
  Map<String, WorkspaceRole> get members {
    if (_members is EqualUnmodifiableMapView) return _members;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_members);
  }

  @override
  final DateTime createdAt;
  @override
  @JsonKey()
  final String plan;

  @override
  String toString() {
    return 'WorkspaceModel(id: $id, name: $name, logoUrl: $logoUrl, ownerId: $ownerId, members: $members, createdAt: $createdAt, plan: $plan)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkspaceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            const DeepCollectionEquality().equals(other._members, _members) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.plan, plan) || other.plan == plan));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, logoUrl, ownerId,
      const DeepCollectionEquality().hash(_members), createdAt, plan);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkspaceModelImplCopyWith<_$WorkspaceModelImpl> get copyWith =>
      __$$WorkspaceModelImplCopyWithImpl<_$WorkspaceModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkspaceModelImplToJson(
      this,
    );
  }
}

abstract class _WorkspaceModel implements WorkspaceModel {
  const factory _WorkspaceModel(
      {required final String id,
      required final String name,
      final String? logoUrl,
      required final String ownerId,
      required final Map<String, WorkspaceRole> members,
      required final DateTime createdAt,
      final String plan}) = _$WorkspaceModelImpl;

  factory _WorkspaceModel.fromJson(Map<String, dynamic> json) =
      _$WorkspaceModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get logoUrl;
  @override
  String get ownerId;
  @override
  Map<String, WorkspaceRole> get members;
  @override
  DateTime get createdAt;
  @override
  String get plan;
  @override
  @JsonKey(ignore: true)
  _$$WorkspaceModelImplCopyWith<_$WorkspaceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
