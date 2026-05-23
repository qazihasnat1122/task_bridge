import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drag_and_drop_lists/drag_and_drop_lists.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

import '../domain/task_model.dart';
import '../domain/task_provider.dart';

class KanbanBoardScreen extends ConsumerStatefulWidget {
  final String projectId;

  const KanbanBoardScreen({super.key, required this.projectId});

  @override
  ConsumerState<KanbanBoardScreen> createState() => _KanbanBoardScreenState();
}

class _KanbanBoardScreenState extends ConsumerState<KanbanBoardScreen> {
  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return AppColors.statusTodo;
      case TaskStatus.inProgress:
        return AppColors.statusInProgress;
      case TaskStatus.review:
        return AppColors.statusReview;
      case TaskStatus.done:
        return AppColors.statusDone;
    }
  }

  String _statusToString(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo: return 'To Do';
      case TaskStatus.inProgress: return 'In Progress';
      case TaskStatus.review: return 'Review';
      case TaskStatus.done: return 'Done';
    }
  }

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

  DragAndDropList _buildColumn(TaskStatus status, List<TaskModel> tasks) {
    return DragAndDropList(
      header: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m, vertical: AppSpacing.s),
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: _getStatusColor(status),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              _statusToString(status),
              style: AppTextStyles.titleMedium,
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.borderLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${tasks.length}',
                style: AppTextStyles.labelSmall,
              ),
            ),
          ],
        ),
      ),
      children: tasks.map((task) => _buildTaskCard(task)).toList(),
      canDrag: false,
    );
  }

  DragAndDropItem _buildTaskCard(TaskModel task) {
    return DragAndDropItem(
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: AppSpacing.m, vertical: AppSpacing.xs),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 4,
                color: _getPriorityColor(task.priority),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.m),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(task.title, style: AppTextStyles.titleMedium),
                      if (task.dueDate != null) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Row(
                          children: [
                            const Icon(Icons.calendar_today, size: 14, color: AppColors.textSecondaryLight),
                            const SizedBox(width: 4),
                            Text(
                              DateFormat('MMM dd').format(task.dueDate!),
                              style: AppTextStyles.labelSmall.copyWith(color: AppColors.textSecondaryLight),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Make sure we filter the tasks for this project
    // This assumes the `taskFiltersProvider` is handling project filtering or we can just filter it here
    final groupedTasks = ref.watch(kanbanGroupedTasksProvider);
    
    // Fallback if the grouping isn't set up perfectly for the screen:
    // Ensure all 4 columns exist even if empty
    final columns = TaskStatus.values.map((status) {
      final tasks = groupedTasks[status] ?? [];
      // Also filter by this specific project ID if kanbanGroupedTasksProvider didn't do it
      final projectTasks = tasks.where((t) => t.projectId == widget.projectId).toList();
      return _buildColumn(status, projectTasks);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Board'),
      ),
      body: DragAndDropLists(
        children: columns,
        onItemReorder: _onItemReorder,
        onListReorder: _onListReorder,
        axis: Axis.horizontal,
        listWidth: 300,
        listPadding: const EdgeInsets.all(8.0),
        itemDivider: const SizedBox(height: 8),
      ),
    );
  }

  void _onItemReorder(int oldItemIndex, int oldListIndex, int newItemIndex, int newListIndex) {
    // Here we handle moving a task from one status column to another, or reordering within a column.
    // To do this properly, we'd need the actual list of tasks.
    // For simplicity in this implementation, we will fetch the grouped tasks again
    final groupedTasks = ref.read(kanbanGroupedTasksProvider);
    
    final oldStatus = TaskStatus.values[oldListIndex];
    final newStatus = TaskStatus.values[newListIndex];
    
    final oldStatusTasks = groupedTasks[oldStatus]?.where((t) => t.projectId == widget.projectId).toList() ?? [];
    
    if (oldItemIndex < oldStatusTasks.length) {
      final task = oldStatusTasks[oldItemIndex];
      
      // If the list changed (status changed)
      if (oldListIndex != newListIndex) {
        ref.read(taskRepositoryProvider).updateTaskStatus(task.workspaceId, task.id, newStatus);
      }
      
      // Note: Reordering within the same column requires an "order" field on the task
      // and calling `reorderKanbanTasks`. The backend repository supports batch writes for this.
    }
  }

  void _onListReorder(int oldListIndex, int newListIndex) {
    // We don't support reordering columns.
  }
}
