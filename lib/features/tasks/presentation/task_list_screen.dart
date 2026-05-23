import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/extensions/datetime_extensions.dart';
import '../domain/task_model.dart';
import '../domain/task_provider.dart';

class TaskListScreen extends ConsumerWidget {
  final String? projectId;

  const TaskListScreen({super.key, this.projectId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var tasks = ref.watch(filteredTasksProvider);
    if (projectId != null) {
      tasks = tasks.where((t) => t.projectId == projectId).toList();
    }

    return Scaffold(
      body: Column(
        children: [
          _buildFilters(ref),
          Expanded(
            child: tasks.isEmpty
                ? const _EmptyState()
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return _TaskTile(task: task);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters(WidgetRef ref) {
    final filters = ref.watch(taskFiltersProvider);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m, vertical: AppSpacing.s),
      child: Row(
        children: [
          FilterChip(
            label: const Text('All'),
            selected: filters.status == null,
            onSelected: (_) => ref.read(taskFiltersProvider.notifier).updateFilter(status: null),
          ),
          const SizedBox(width: AppSpacing.xs),
          FilterChip(
            label: const Text('To Do'),
            selected: filters.status == TaskStatus.todo,
            onSelected: (_) => ref.read(taskFiltersProvider.notifier).updateFilter(status: TaskStatus.todo),
          ),
          const SizedBox(width: AppSpacing.xs),
          FilterChip(
            label: const Text('In Progress'),
            selected: filters.status == TaskStatus.inProgress,
            onSelected: (_) => ref.read(taskFiltersProvider.notifier).updateFilter(status: TaskStatus.inProgress),
          ),
          const SizedBox(width: AppSpacing.xs),
          FilterChip(
            label: const Text('Done'),
            selected: filters.status == TaskStatus.done,
            onSelected: (_) => ref.read(taskFiltersProvider.notifier).updateFilter(status: TaskStatus.done),
          ),
        ],
      ),
    );
  }
}

class _TaskTile extends ConsumerWidget {
  final TaskModel task;

  const _TaskTile({required this.task});

  Color _getPriorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.none:
        return AppColors.priorityNone;
      case TaskPriority.low:
        return AppColors.priorityLow;
      case TaskPriority.medium:
        return AppColors.priorityMedium;
      case TaskPriority.high:
        return AppColors.priorityHigh;
      case TaskPriority.urgent:
        return AppColors.priorityUrgent;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Slidable(
      key: ValueKey(task.id),
      startActionPane: ActionPane(
        motion: ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (_) {
              ref.read(taskRepositoryProvider).updateTaskStatus(task.workspaceId, task.id, TaskStatus.done);
            },
            backgroundColor: AppColors.statusDone,
            foregroundColor: Colors.white,
            icon: Icons.check,
            label: 'Complete',
          ),
        ],
      ),
      endActionPane: ActionPane(
        motion: ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (_) {
              ref.read(taskRepositoryProvider).deleteTask(task.workspaceId, task.id);
            },
            backgroundColor: AppColors.priorityUrgent,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Delete',
          ),
        ],
      ),
      child: ListTile(
        onTap: () => context.push('/tasks/${task.id}'),
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.m, vertical: AppSpacing.xs),
        leading: Container(
          width: 4,
          height: 40,
          decoration: BoxDecoration(
            color: _getPriorityColor(task.priority),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        title: Text(
          task.title,
          style: AppTextStyles.titleMedium.copyWith(
            decoration: task.status == TaskStatus.done ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: task.dueDate != null
            ? Text(
                task.dueDate!.formatRelativeDue(),
                style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
              )
            : null,
        trailing: const CircleAvatar(
          radius: 16,
          backgroundColor: Colors.grey,
          child: Icon(Icons.person, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.check_circle_outline, size: 100, color: Colors.grey),
          const SizedBox(height: AppSpacing.l),
          const Text(
            'No tasks here',
            style: AppTextStyles.titleLarge,
          ),
          const SizedBox(height: AppSpacing.s),
          Text(
            'Add your first task to get started',
            style: AppTextStyles.bodyMedium.copyWith(color: Colors.grey),
          ),
          const SizedBox(height: AppSpacing.l),
          ElevatedButton(
            onPressed: () => context.push('/tasks/new'),
            child: const Text('Add Task'),
          ),
        ],
      ),
    );
  }
}
