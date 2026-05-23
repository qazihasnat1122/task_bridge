// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$taskRepositoryHash() => r'3bbafb121574b9e721dc747f751381c7bce4ea15';

/// See also [taskRepository].
@ProviderFor(taskRepository)
final taskRepositoryProvider = AutoDisposeProvider<TaskRepository>.internal(
  taskRepository,
  name: r'taskRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$taskRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef TaskRepositoryRef = AutoDisposeProviderRef<TaskRepository>;
String _$rawTasksHash() => r'5102cbc5f696635dca6009df5bec30fc5fd4a0ba';

/// See also [rawTasks].
@ProviderFor(rawTasks)
final rawTasksProvider = AutoDisposeStreamProvider<List<TaskModel>>.internal(
  rawTasks,
  name: r'rawTasksProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$rawTasksHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef RawTasksRef = AutoDisposeStreamProviderRef<List<TaskModel>>;
String _$filteredTasksHash() => r'b137c59fe860f975e6a183ec81a703031a0b37bb';

/// See also [filteredTasks].
@ProviderFor(filteredTasks)
final filteredTasksProvider = AutoDisposeProvider<List<TaskModel>>.internal(
  filteredTasks,
  name: r'filteredTasksProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$filteredTasksHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef FilteredTasksRef = AutoDisposeProviderRef<List<TaskModel>>;
String _$kanbanGroupedTasksHash() =>
    r'bbeb7fb5979b0e15077a206ba0dee36903dfee17';

/// See also [kanbanGroupedTasks].
@ProviderFor(kanbanGroupedTasks)
final kanbanGroupedTasksProvider =
    AutoDisposeProvider<Map<TaskStatus, List<TaskModel>>>.internal(
  kanbanGroupedTasks,
  name: r'kanbanGroupedTasksProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$kanbanGroupedTasksHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef KanbanGroupedTasksRef
    = AutoDisposeProviderRef<Map<TaskStatus, List<TaskModel>>>;
String _$taskFiltersHash() => r'c14a3663a8aec74cb259b8635c222312666e0091';

/// See also [TaskFilters].
@ProviderFor(TaskFilters)
final taskFiltersProvider =
    AutoDisposeNotifierProvider<TaskFilters, TaskFilterState>.internal(
  TaskFilters.new,
  name: r'taskFiltersProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$taskFiltersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$TaskFilters = AutoDisposeNotifier<TaskFilterState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
