import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:collection/collection.dart';
import 'task_model.dart';
import '../../workspace/domain/workspace_provider.dart';
import '../data/task_repository.dart';

part 'task_provider.g.dart';

@riverpod
TaskRepository taskRepository(TaskRepositoryRef ref) {
  return FirebaseTaskRepository();
}

@riverpod
class TaskFilters extends _$TaskFilters {
  @override
  TaskFilterState build() => const TaskFilterState();

  void updateFilter({
    String? projectId,
    String? assigneeId,
    TaskStatus? status,
    TaskPriority? priority,
    bool? showCompleted,
    String? searchQuery,
    TaskSortBy? sortBy,
  }) {
    state = state.copyWith(
      projectId: projectId,
      assigneeId: assigneeId,
      status: status,
      priority: priority,
      showCompleted: showCompleted ?? state.showCompleted,
      searchQuery: searchQuery,
      sortBy: sortBy ?? state.sortBy,
    );
  }
}

class TaskFilterState {
  final String? projectId;
  final String? assigneeId;
  final TaskStatus? status;
  final TaskPriority? priority;
  final bool showCompleted;
  final String? searchQuery;
  final TaskSortBy sortBy;

  const TaskFilterState({
    this.projectId,
    this.assigneeId,
    this.status,
    this.priority,
    this.showCompleted = false,
    this.searchQuery,
    this.sortBy = TaskSortBy.dueDate,
  });

  TaskFilterState copyWith({
    String? projectId,
    String? assigneeId,
    TaskStatus? status,
    TaskPriority? priority,
    bool? showCompleted,
    String? searchQuery,
    TaskSortBy? sortBy,
  }) {
    return TaskFilterState(
      projectId: projectId ?? this.projectId,
      assigneeId: assigneeId ?? this.assigneeId,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      showCompleted: showCompleted ?? this.showCompleted,
      searchQuery: searchQuery ?? this.searchQuery,
      sortBy: sortBy ?? this.sortBy,
    );
  }
}

enum TaskSortBy { dueDate, priority, title, created }

@riverpod
Stream<List<TaskModel>> rawTasks(RawTasksRef ref) {
  final wsId = ref.watch(currentWorkspaceIdProvider);
  if (wsId.isEmpty) return Stream.value([]);
  
  final repo = ref.watch(taskRepositoryProvider);
  return repo.watchTasks(workspaceId: wsId);
}

@riverpod
List<TaskModel> filteredTasks(FilteredTasksRef ref) {
  final tasks = ref.watch(rawTasksProvider).valueOrNull ?? [];
  final filters = ref.watch(taskFiltersProvider);

  var result = tasks.where((t) {
    if (!filters.showCompleted && t.status == TaskStatus.done) return false;
    if (filters.projectId != null && t.projectId != filters.projectId) return false;
    if (filters.assigneeId != null && t.assigneeId != filters.assigneeId) return false;
    if (filters.status != null && t.status != filters.status) return false;
    if (filters.priority != null && t.priority != filters.priority) return false;
    if (filters.searchQuery != null && filters.searchQuery!.isNotEmpty) {
      if (!t.title.toLowerCase().contains(filters.searchQuery!.toLowerCase())) {
        return false;
      }
    }
    return true;
  }).toList();

  switch (filters.sortBy) {
    case TaskSortBy.dueDate:
      result.sort((a, b) {
        if (a.dueDate == null && b.dueDate == null) return 0;
        if (a.dueDate == null) return 1;
        if (b.dueDate == null) return -1;
        return a.dueDate!.compareTo(b.dueDate!);
      });
      break;
    case TaskSortBy.priority:
      result.sort((a, b) => b.priority.index.compareTo(a.priority.index));
      break;
    case TaskSortBy.title:
      result.sort((a, b) => a.title.compareTo(b.title));
      break;
    case TaskSortBy.created:
      result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      break;
  }

  return result;
}

@riverpod
Map<TaskStatus, List<TaskModel>> kanbanGroupedTasks(KanbanGroupedTasksRef ref) {
  final tasks = ref.watch(filteredTasksProvider);
  final projectId = ref.watch(taskFiltersProvider).projectId;
  
  final filtered = projectId != null 
      ? tasks.where((t) => t.projectId == projectId)
      : tasks;
      
  return groupBy(filtered, (t) => t.status);
}
