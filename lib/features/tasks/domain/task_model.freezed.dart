// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

TaskModel _$TaskModelFromJson(Map<String, dynamic> json) {
  return _TaskModel.fromJson(json);
}

/// @nodoc
mixin _$TaskModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get workspaceId => throw _privateConstructorUsedError;
  String? get projectId => throw _privateConstructorUsedError;
  String get creatorId => throw _privateConstructorUsedError;
  String? get assigneeId => throw _privateConstructorUsedError;
  TaskStatus get status => throw _privateConstructorUsedError;
  TaskPriority get priority => throw _privateConstructorUsedError;
  DateTime? get dueDate => throw _privateConstructorUsedError;
  DateTime? get reminderAt => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  List<String> get tagIds => throw _privateConstructorUsedError;
  List<SubTask> get subTasks => throw _privateConstructorUsedError;
  List<String> get attachmentUrls => throw _privateConstructorUsedError;
  RecurrenceRule? get recurrence => throw _privateConstructorUsedError;
  int? get estimatedMinutes => throw _privateConstructorUsedError;
  int? get actualMinutes => throw _privateConstructorUsedError;
  int get commentCount => throw _privateConstructorUsedError;
  bool get isArchived => throw _privateConstructorUsedError;
  String? get parentTaskId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TaskModelCopyWith<TaskModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskModelCopyWith<$Res> {
  factory $TaskModelCopyWith(TaskModel value, $Res Function(TaskModel) then) =
      _$TaskModelCopyWithImpl<$Res, TaskModel>;
  @useResult
  $Res call(
      {String id,
      String title,
      String? description,
      String workspaceId,
      String? projectId,
      String creatorId,
      String? assigneeId,
      TaskStatus status,
      TaskPriority priority,
      DateTime? dueDate,
      DateTime? reminderAt,
      DateTime createdAt,
      DateTime? completedAt,
      List<String> tagIds,
      List<SubTask> subTasks,
      List<String> attachmentUrls,
      RecurrenceRule? recurrence,
      int? estimatedMinutes,
      int? actualMinutes,
      int commentCount,
      bool isArchived,
      String? parentTaskId});

  $RecurrenceRuleCopyWith<$Res>? get recurrence;
}

/// @nodoc
class _$TaskModelCopyWithImpl<$Res, $Val extends TaskModel>
    implements $TaskModelCopyWith<$Res> {
  _$TaskModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? workspaceId = null,
    Object? projectId = freezed,
    Object? creatorId = null,
    Object? assigneeId = freezed,
    Object? status = null,
    Object? priority = null,
    Object? dueDate = freezed,
    Object? reminderAt = freezed,
    Object? createdAt = null,
    Object? completedAt = freezed,
    Object? tagIds = null,
    Object? subTasks = null,
    Object? attachmentUrls = null,
    Object? recurrence = freezed,
    Object? estimatedMinutes = freezed,
    Object? actualMinutes = freezed,
    Object? commentCount = null,
    Object? isArchived = null,
    Object? parentTaskId = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      workspaceId: null == workspaceId
          ? _value.workspaceId
          : workspaceId // ignore: cast_nullable_to_non_nullable
              as String,
      projectId: freezed == projectId
          ? _value.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String?,
      creatorId: null == creatorId
          ? _value.creatorId
          : creatorId // ignore: cast_nullable_to_non_nullable
              as String,
      assigneeId: freezed == assigneeId
          ? _value.assigneeId
          : assigneeId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TaskStatus,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as TaskPriority,
      dueDate: freezed == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      reminderAt: freezed == reminderAt
          ? _value.reminderAt
          : reminderAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      tagIds: null == tagIds
          ? _value.tagIds
          : tagIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      subTasks: null == subTasks
          ? _value.subTasks
          : subTasks // ignore: cast_nullable_to_non_nullable
              as List<SubTask>,
      attachmentUrls: null == attachmentUrls
          ? _value.attachmentUrls
          : attachmentUrls // ignore: cast_nullable_to_non_nullable
              as List<String>,
      recurrence: freezed == recurrence
          ? _value.recurrence
          : recurrence // ignore: cast_nullable_to_non_nullable
              as RecurrenceRule?,
      estimatedMinutes: freezed == estimatedMinutes
          ? _value.estimatedMinutes
          : estimatedMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      actualMinutes: freezed == actualMinutes
          ? _value.actualMinutes
          : actualMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      commentCount: null == commentCount
          ? _value.commentCount
          : commentCount // ignore: cast_nullable_to_non_nullable
              as int,
      isArchived: null == isArchived
          ? _value.isArchived
          : isArchived // ignore: cast_nullable_to_non_nullable
              as bool,
      parentTaskId: freezed == parentTaskId
          ? _value.parentTaskId
          : parentTaskId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $RecurrenceRuleCopyWith<$Res>? get recurrence {
    if (_value.recurrence == null) {
      return null;
    }

    return $RecurrenceRuleCopyWith<$Res>(_value.recurrence!, (value) {
      return _then(_value.copyWith(recurrence: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$TaskModelImplCopyWith<$Res>
    implements $TaskModelCopyWith<$Res> {
  factory _$$TaskModelImplCopyWith(
          _$TaskModelImpl value, $Res Function(_$TaskModelImpl) then) =
      __$$TaskModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String? description,
      String workspaceId,
      String? projectId,
      String creatorId,
      String? assigneeId,
      TaskStatus status,
      TaskPriority priority,
      DateTime? dueDate,
      DateTime? reminderAt,
      DateTime createdAt,
      DateTime? completedAt,
      List<String> tagIds,
      List<SubTask> subTasks,
      List<String> attachmentUrls,
      RecurrenceRule? recurrence,
      int? estimatedMinutes,
      int? actualMinutes,
      int commentCount,
      bool isArchived,
      String? parentTaskId});

  @override
  $RecurrenceRuleCopyWith<$Res>? get recurrence;
}

/// @nodoc
class __$$TaskModelImplCopyWithImpl<$Res>
    extends _$TaskModelCopyWithImpl<$Res, _$TaskModelImpl>
    implements _$$TaskModelImplCopyWith<$Res> {
  __$$TaskModelImplCopyWithImpl(
      _$TaskModelImpl _value, $Res Function(_$TaskModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = freezed,
    Object? workspaceId = null,
    Object? projectId = freezed,
    Object? creatorId = null,
    Object? assigneeId = freezed,
    Object? status = null,
    Object? priority = null,
    Object? dueDate = freezed,
    Object? reminderAt = freezed,
    Object? createdAt = null,
    Object? completedAt = freezed,
    Object? tagIds = null,
    Object? subTasks = null,
    Object? attachmentUrls = null,
    Object? recurrence = freezed,
    Object? estimatedMinutes = freezed,
    Object? actualMinutes = freezed,
    Object? commentCount = null,
    Object? isArchived = null,
    Object? parentTaskId = freezed,
  }) {
    return _then(_$TaskModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      workspaceId: null == workspaceId
          ? _value.workspaceId
          : workspaceId // ignore: cast_nullable_to_non_nullable
              as String,
      projectId: freezed == projectId
          ? _value.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String?,
      creatorId: null == creatorId
          ? _value.creatorId
          : creatorId // ignore: cast_nullable_to_non_nullable
              as String,
      assigneeId: freezed == assigneeId
          ? _value.assigneeId
          : assigneeId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TaskStatus,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as TaskPriority,
      dueDate: freezed == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      reminderAt: freezed == reminderAt
          ? _value.reminderAt
          : reminderAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      tagIds: null == tagIds
          ? _value._tagIds
          : tagIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      subTasks: null == subTasks
          ? _value._subTasks
          : subTasks // ignore: cast_nullable_to_non_nullable
              as List<SubTask>,
      attachmentUrls: null == attachmentUrls
          ? _value._attachmentUrls
          : attachmentUrls // ignore: cast_nullable_to_non_nullable
              as List<String>,
      recurrence: freezed == recurrence
          ? _value.recurrence
          : recurrence // ignore: cast_nullable_to_non_nullable
              as RecurrenceRule?,
      estimatedMinutes: freezed == estimatedMinutes
          ? _value.estimatedMinutes
          : estimatedMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      actualMinutes: freezed == actualMinutes
          ? _value.actualMinutes
          : actualMinutes // ignore: cast_nullable_to_non_nullable
              as int?,
      commentCount: null == commentCount
          ? _value.commentCount
          : commentCount // ignore: cast_nullable_to_non_nullable
              as int,
      isArchived: null == isArchived
          ? _value.isArchived
          : isArchived // ignore: cast_nullable_to_non_nullable
              as bool,
      parentTaskId: freezed == parentTaskId
          ? _value.parentTaskId
          : parentTaskId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TaskModelImpl implements _TaskModel {
  const _$TaskModelImpl(
      {required this.id,
      required this.title,
      this.description,
      required this.workspaceId,
      this.projectId,
      required this.creatorId,
      this.assigneeId,
      required this.status,
      required this.priority,
      this.dueDate,
      this.reminderAt,
      required this.createdAt,
      this.completedAt,
      final List<String> tagIds = const [],
      final List<SubTask> subTasks = const [],
      final List<String> attachmentUrls = const [],
      this.recurrence,
      this.estimatedMinutes,
      this.actualMinutes,
      this.commentCount = 0,
      this.isArchived = false,
      this.parentTaskId})
      : _tagIds = tagIds,
        _subTasks = subTasks,
        _attachmentUrls = attachmentUrls;

  factory _$TaskModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String? description;
  @override
  final String workspaceId;
  @override
  final String? projectId;
  @override
  final String creatorId;
  @override
  final String? assigneeId;
  @override
  final TaskStatus status;
  @override
  final TaskPriority priority;
  @override
  final DateTime? dueDate;
  @override
  final DateTime? reminderAt;
  @override
  final DateTime createdAt;
  @override
  final DateTime? completedAt;
  final List<String> _tagIds;
  @override
  @JsonKey()
  List<String> get tagIds {
    if (_tagIds is EqualUnmodifiableListView) return _tagIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tagIds);
  }

  final List<SubTask> _subTasks;
  @override
  @JsonKey()
  List<SubTask> get subTasks {
    if (_subTasks is EqualUnmodifiableListView) return _subTasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subTasks);
  }

  final List<String> _attachmentUrls;
  @override
  @JsonKey()
  List<String> get attachmentUrls {
    if (_attachmentUrls is EqualUnmodifiableListView) return _attachmentUrls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachmentUrls);
  }

  @override
  final RecurrenceRule? recurrence;
  @override
  final int? estimatedMinutes;
  @override
  final int? actualMinutes;
  @override
  @JsonKey()
  final int commentCount;
  @override
  @JsonKey()
  final bool isArchived;
  @override
  final String? parentTaskId;

  @override
  String toString() {
    return 'TaskModel(id: $id, title: $title, description: $description, workspaceId: $workspaceId, projectId: $projectId, creatorId: $creatorId, assigneeId: $assigneeId, status: $status, priority: $priority, dueDate: $dueDate, reminderAt: $reminderAt, createdAt: $createdAt, completedAt: $completedAt, tagIds: $tagIds, subTasks: $subTasks, attachmentUrls: $attachmentUrls, recurrence: $recurrence, estimatedMinutes: $estimatedMinutes, actualMinutes: $actualMinutes, commentCount: $commentCount, isArchived: $isArchived, parentTaskId: $parentTaskId)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.workspaceId, workspaceId) ||
                other.workspaceId == workspaceId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.creatorId, creatorId) ||
                other.creatorId == creatorId) &&
            (identical(other.assigneeId, assigneeId) ||
                other.assigneeId == assigneeId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.reminderAt, reminderAt) ||
                other.reminderAt == reminderAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            const DeepCollectionEquality().equals(other._tagIds, _tagIds) &&
            const DeepCollectionEquality().equals(other._subTasks, _subTasks) &&
            const DeepCollectionEquality()
                .equals(other._attachmentUrls, _attachmentUrls) &&
            (identical(other.recurrence, recurrence) ||
                other.recurrence == recurrence) &&
            (identical(other.estimatedMinutes, estimatedMinutes) ||
                other.estimatedMinutes == estimatedMinutes) &&
            (identical(other.actualMinutes, actualMinutes) ||
                other.actualMinutes == actualMinutes) &&
            (identical(other.commentCount, commentCount) ||
                other.commentCount == commentCount) &&
            (identical(other.isArchived, isArchived) ||
                other.isArchived == isArchived) &&
            (identical(other.parentTaskId, parentTaskId) ||
                other.parentTaskId == parentTaskId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        title,
        description,
        workspaceId,
        projectId,
        creatorId,
        assigneeId,
        status,
        priority,
        dueDate,
        reminderAt,
        createdAt,
        completedAt,
        const DeepCollectionEquality().hash(_tagIds),
        const DeepCollectionEquality().hash(_subTasks),
        const DeepCollectionEquality().hash(_attachmentUrls),
        recurrence,
        estimatedMinutes,
        actualMinutes,
        commentCount,
        isArchived,
        parentTaskId
      ]);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskModelImplCopyWith<_$TaskModelImpl> get copyWith =>
      __$$TaskModelImplCopyWithImpl<_$TaskModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskModelImplToJson(
      this,
    );
  }
}

abstract class _TaskModel implements TaskModel {
  const factory _TaskModel(
      {required final String id,
      required final String title,
      final String? description,
      required final String workspaceId,
      final String? projectId,
      required final String creatorId,
      final String? assigneeId,
      required final TaskStatus status,
      required final TaskPriority priority,
      final DateTime? dueDate,
      final DateTime? reminderAt,
      required final DateTime createdAt,
      final DateTime? completedAt,
      final List<String> tagIds,
      final List<SubTask> subTasks,
      final List<String> attachmentUrls,
      final RecurrenceRule? recurrence,
      final int? estimatedMinutes,
      final int? actualMinutes,
      final int commentCount,
      final bool isArchived,
      final String? parentTaskId}) = _$TaskModelImpl;

  factory _TaskModel.fromJson(Map<String, dynamic> json) =
      _$TaskModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String? get description;
  @override
  String get workspaceId;
  @override
  String? get projectId;
  @override
  String get creatorId;
  @override
  String? get assigneeId;
  @override
  TaskStatus get status;
  @override
  TaskPriority get priority;
  @override
  DateTime? get dueDate;
  @override
  DateTime? get reminderAt;
  @override
  DateTime get createdAt;
  @override
  DateTime? get completedAt;
  @override
  List<String> get tagIds;
  @override
  List<SubTask> get subTasks;
  @override
  List<String> get attachmentUrls;
  @override
  RecurrenceRule? get recurrence;
  @override
  int? get estimatedMinutes;
  @override
  int? get actualMinutes;
  @override
  int get commentCount;
  @override
  bool get isArchived;
  @override
  String? get parentTaskId;
  @override
  @JsonKey(ignore: true)
  _$$TaskModelImplCopyWith<_$TaskModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
