// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_filters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

/// @nodoc
mixin _$TaskFilters {
  String? get projectId => throw _privateConstructorUsedError;
  String? get assigneeId => throw _privateConstructorUsedError;
  TaskStatus? get status => throw _privateConstructorUsedError;
  TaskPriority? get priority => throw _privateConstructorUsedError;
  DateRange? get dateRange => throw _privateConstructorUsedError;
  String? get searchQuery => throw _privateConstructorUsedError;
  bool get showCompleted => throw _privateConstructorUsedError;
  TaskSortBy get sortBy => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $TaskFiltersCopyWith<TaskFilters> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskFiltersCopyWith<$Res> {
  factory $TaskFiltersCopyWith(
          TaskFilters value, $Res Function(TaskFilters) then) =
      _$TaskFiltersCopyWithImpl<$Res, TaskFilters>;
  @useResult
  $Res call(
      {String? projectId,
      String? assigneeId,
      TaskStatus? status,
      TaskPriority? priority,
      DateRange? dateRange,
      String? searchQuery,
      bool showCompleted,
      TaskSortBy sortBy});
}

/// @nodoc
class _$TaskFiltersCopyWithImpl<$Res, $Val extends TaskFilters>
    implements $TaskFiltersCopyWith<$Res> {
  _$TaskFiltersCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? projectId = freezed,
    Object? assigneeId = freezed,
    Object? status = freezed,
    Object? priority = freezed,
    Object? dateRange = freezed,
    Object? searchQuery = freezed,
    Object? showCompleted = null,
    Object? sortBy = null,
  }) {
    return _then(_value.copyWith(
      projectId: freezed == projectId
          ? _value.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String?,
      assigneeId: freezed == assigneeId
          ? _value.assigneeId
          : assigneeId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TaskStatus?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as TaskPriority?,
      dateRange: freezed == dateRange
          ? _value.dateRange
          : dateRange // ignore: cast_nullable_to_non_nullable
              as DateRange?,
      searchQuery: freezed == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String?,
      showCompleted: null == showCompleted
          ? _value.showCompleted
          : showCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      sortBy: null == sortBy
          ? _value.sortBy
          : sortBy // ignore: cast_nullable_to_non_nullable
              as TaskSortBy,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TaskFiltersImplCopyWith<$Res>
    implements $TaskFiltersCopyWith<$Res> {
  factory _$$TaskFiltersImplCopyWith(
          _$TaskFiltersImpl value, $Res Function(_$TaskFiltersImpl) then) =
      __$$TaskFiltersImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? projectId,
      String? assigneeId,
      TaskStatus? status,
      TaskPriority? priority,
      DateRange? dateRange,
      String? searchQuery,
      bool showCompleted,
      TaskSortBy sortBy});
}

/// @nodoc
class __$$TaskFiltersImplCopyWithImpl<$Res>
    extends _$TaskFiltersCopyWithImpl<$Res, _$TaskFiltersImpl>
    implements _$$TaskFiltersImplCopyWith<$Res> {
  __$$TaskFiltersImplCopyWithImpl(
      _$TaskFiltersImpl _value, $Res Function(_$TaskFiltersImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? projectId = freezed,
    Object? assigneeId = freezed,
    Object? status = freezed,
    Object? priority = freezed,
    Object? dateRange = freezed,
    Object? searchQuery = freezed,
    Object? showCompleted = null,
    Object? sortBy = null,
  }) {
    return _then(_$TaskFiltersImpl(
      projectId: freezed == projectId
          ? _value.projectId
          : projectId // ignore: cast_nullable_to_non_nullable
              as String?,
      assigneeId: freezed == assigneeId
          ? _value.assigneeId
          : assigneeId // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as TaskStatus?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as TaskPriority?,
      dateRange: freezed == dateRange
          ? _value.dateRange
          : dateRange // ignore: cast_nullable_to_non_nullable
              as DateRange?,
      searchQuery: freezed == searchQuery
          ? _value.searchQuery
          : searchQuery // ignore: cast_nullable_to_non_nullable
              as String?,
      showCompleted: null == showCompleted
          ? _value.showCompleted
          : showCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      sortBy: null == sortBy
          ? _value.sortBy
          : sortBy // ignore: cast_nullable_to_non_nullable
              as TaskSortBy,
    ));
  }
}

/// @nodoc

class _$TaskFiltersImpl extends _TaskFilters {
  const _$TaskFiltersImpl(
      {this.projectId,
      this.assigneeId,
      this.status,
      this.priority,
      this.dateRange,
      this.searchQuery,
      this.showCompleted = true,
      this.sortBy = TaskSortBy.dateDesc})
      : super._();

  @override
  final String? projectId;
  @override
  final String? assigneeId;
  @override
  final TaskStatus? status;
  @override
  final TaskPriority? priority;
  @override
  final DateRange? dateRange;
  @override
  final String? searchQuery;
  @override
  @JsonKey()
  final bool showCompleted;
  @override
  @JsonKey()
  final TaskSortBy sortBy;

  @override
  String toString() {
    return 'TaskFilters(projectId: $projectId, assigneeId: $assigneeId, status: $status, priority: $priority, dateRange: $dateRange, searchQuery: $searchQuery, showCompleted: $showCompleted, sortBy: $sortBy)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskFiltersImpl &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.assigneeId, assigneeId) ||
                other.assigneeId == assigneeId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.dateRange, dateRange) ||
                other.dateRange == dateRange) &&
            (identical(other.searchQuery, searchQuery) ||
                other.searchQuery == searchQuery) &&
            (identical(other.showCompleted, showCompleted) ||
                other.showCompleted == showCompleted) &&
            (identical(other.sortBy, sortBy) || other.sortBy == sortBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, projectId, assigneeId, status,
      priority, dateRange, searchQuery, showCompleted, sortBy);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskFiltersImplCopyWith<_$TaskFiltersImpl> get copyWith =>
      __$$TaskFiltersImplCopyWithImpl<_$TaskFiltersImpl>(this, _$identity);
}

abstract class _TaskFilters extends TaskFilters {
  const factory _TaskFilters(
      {final String? projectId,
      final String? assigneeId,
      final TaskStatus? status,
      final TaskPriority? priority,
      final DateRange? dateRange,
      final String? searchQuery,
      final bool showCompleted,
      final TaskSortBy sortBy}) = _$TaskFiltersImpl;
  const _TaskFilters._() : super._();

  @override
  String? get projectId;
  @override
  String? get assigneeId;
  @override
  TaskStatus? get status;
  @override
  TaskPriority? get priority;
  @override
  DateRange? get dateRange;
  @override
  String? get searchQuery;
  @override
  bool get showCompleted;
  @override
  TaskSortBy get sortBy;
  @override
  @JsonKey(ignore: true)
  _$$TaskFiltersImplCopyWith<_$TaskFiltersImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
