import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:collection/collection.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

import '../../workspace/domain/workspace_provider.dart';
import '../domain/task_model.dart';
import '../domain/sub_task.dart';
import '../domain/comment_model.dart';
import '../domain/task_provider.dart';
import '../data/comment_repository.dart';

final commentRepoProvider = Provider<CommentRepository>((ref) {
  return FirebaseCommentRepository();
});

final taskCommentsProvider = StreamProvider.family<List<CommentModel>, String>((ref, taskId) {
  final wsId = ref.watch(currentWorkspaceIdProvider);
  return ref.watch(commentRepoProvider).watchComments(wsId, taskId);
});

class TaskDetailScreen extends ConsumerStatefulWidget {
  final String taskId;

  const TaskDetailScreen({super.key, required this.taskId});

  @override
  ConsumerState<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends ConsumerState<TaskDetailScreen> {
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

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
      case TaskStatus.todo: return 'Todo';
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

  String _priorityToString(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.none: return 'None';
      case TaskPriority.low: return 'Low';
      case TaskPriority.medium: return 'Medium';
      case TaskPriority.high: return 'High';
      case TaskPriority.urgent: return 'Urgent';
    }
  }

  Widget _buildStatusDropdown(TaskModel task) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s, vertical: AppSpacing.xxs),
      decoration: BoxDecoration(
        color: _getStatusColor(task.status).withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _getStatusColor(task.status)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<TaskStatus>(
          value: task.status,
          isDense: true,
          icon: Icon(Icons.arrow_drop_down, color: _getStatusColor(task.status)),
          onChanged: (TaskStatus? newStatus) {
            if (newStatus != null && newStatus != task.status) {
              ref.read(taskRepositoryProvider).updateTaskStatus(task.workspaceId, task.id, newStatus);
            }
          },
          items: TaskStatus.values.map((status) {
            return DropdownMenuItem(
              value: status,
              child: Text(
                _statusToString(status),
                style: AppTextStyles.labelLarge.copyWith(color: _getStatusColor(status)),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildPrioritySelector(TaskModel task) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: AppSpacing.xs),
          child: Text('Priority:', style: AppTextStyles.titleMedium),
        ),
        const SizedBox(width: AppSpacing.s),
        Expanded(
          child: Wrap(
            spacing: AppSpacing.xs,
            runSpacing: 0,
            children: TaskPriority.values.map((priority) {
              final isSelected = task.priority == priority;
              return ChoiceChip(
                label: Text(_priorityToString(priority)),
                selected: isSelected,
                showCheckmark: false,
                selectedColor: _getPriorityColor(priority).withOpacity(0.2),
                labelStyle: TextStyle(
                  color: isSelected ? _getPriorityColor(priority) : AppColors.textSecondaryLight,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
                onSelected: (selected) {
                  if (selected && task.priority != priority) {
                    ref.read(taskRepositoryProvider).updateTask(task.copyWith(priority: priority));
                  }
                },
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildDueDatePicker(TaskModel task) {
    final dateFormat = DateFormat('MMM dd, yyyy - hh:mm a');
    return Row(
      children: [
        const Icon(Icons.calendar_today, color: AppColors.textSecondaryLight, size: 20),
        const SizedBox(width: AppSpacing.s),
        Expanded(
          child: Text(
            task.dueDate != null ? dateFormat.format(task.dueDate!) : 'No due date set',
            style: AppTextStyles.bodyLarge,
          ),
        ),
        TextButton(
          onPressed: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: task.dueDate ?? DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
            );
            if (date != null) {
              if (!mounted) return;
              final time = await showTimePicker(
                context: context,
                initialTime: task.dueDate != null 
                    ? TimeOfDay.fromDateTime(task.dueDate!) 
                    : TimeOfDay.now(),
              );
              if (time != null) {
                final newDueDate = DateTime(
                  date.year, date.month, date.day, time.hour, time.minute
                );
                ref.read(taskRepositoryProvider).updateTask(task.copyWith(dueDate: newDueDate));
              }
            }
          },
          child: const Text('Set Date'),
        ),
      ],
    );
  }

  Widget _buildSubTasks(TaskModel task) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...task.subTasks.map((sub) {
          return CheckboxListTile(
            title: Text(
              sub.title,
              style: TextStyle(
                decoration: sub.isCompleted ? TextDecoration.lineThrough : null,
                color: sub.isCompleted ? AppColors.textSecondaryLight : null,
              ),
            ),
            value: sub.isCompleted,
            onChanged: (val) {
              ref.read(taskRepositoryProvider).toggleSubTask(task.workspaceId, task.id, sub.id);
            },
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            dense: true,
          );
        }).toList(),
        TextField(
          decoration: const InputDecoration(
            hintText: 'Add new subtask...',
            prefixIcon: Icon(Icons.add, size: 20),
            border: InputBorder.none,
            isDense: true,
          ),
          onSubmitted: (val) {
            if (val.trim().isNotEmpty) {
              final newSub = SubTask(
                id: const Uuid().v4(),
                title: val.trim(),
              );
              ref.read(taskRepositoryProvider).addSubTask(task.workspaceId, task.id, newSub);
            }
          },
        ),
      ],
    );
  }

  Widget _buildCommentsList(String taskId) {
    final commentsAsync = ref.watch(taskCommentsProvider(taskId));

    return commentsAsync.when(
      data: (comments) {
        if (comments.isEmpty) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.m),
              child: Text('No comments yet.', style: AppTextStyles.bodyMedium),
            ),
          );
        }

        return SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final comment = comments[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.primary.withOpacity(0.2),
                  child: Text(
                    comment.authorId.substring(0, 1).toUpperCase(),
                    style: const TextStyle(color: AppColors.primary),
                  ),
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(comment.authorId, style: AppTextStyles.labelLarge),
                    Text(
                      DateFormat('MMM dd, hh:mm a').format(comment.createdAt),
                      style: AppTextStyles.labelSmall.copyWith(color: AppColors.textSecondaryLight),
                    ),
                  ],
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xxs),
                  child: Text(comment.body, style: AppTextStyles.bodyMedium),
                ),
              );
            },
            childCount: comments.length,
          ),
        );
      },
      loading: () => const SliverToBoxAdapter(
        child: Center(child: Padding(
          padding: EdgeInsets.all(AppSpacing.m),
          child: CircularProgressIndicator(),
        )),
      ),
      error: (e, st) => SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.m),
          child: Text('Error: $e', style: const TextStyle(color: AppColors.priorityUrgent)),
        ),
      ),
    );
  }

  Widget _buildCommentInput(TaskModel task) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.m,
        right: AppSpacing.m,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.m,
        top: AppSpacing.m,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _commentController,
              decoration: InputDecoration(
                hintText: 'Add a comment...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: AppColors.borderLight),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: AppColors.borderLight),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.m, vertical: AppSpacing.s),
              ),
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _submitComment(task),
            ),
          ),
          const SizedBox(width: AppSpacing.s),
          Container(
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white, size: 20),
              onPressed: () => _submitComment(task),
            ),
          ),
        ],
      ),
    );
  }

  void _submitComment(TaskModel task) {
    final text = _commentController.text.trim();
    if (text.isNotEmpty) {
      final comment = CommentModel(
        id: const Uuid().v4(),
        taskId: task.id,
        authorId: 'User', // Normally fetched from current user state
        body: text,
        createdAt: DateTime.now(),
      );
      ref.read(commentRepoProvider).addComment(task.workspaceId, comment);
      _commentController.clear();
      // Unfocus keyboard
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final task = ref.watch(rawTasksProvider.select(
      (data) => data.valueOrNull?.firstWhereOrNull((t) => t.id == widget.taskId)
    ));

    if (task == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: Text(task.title),
            pinned: true,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.m),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _buildStatusDropdown(task),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.m),
                  if (task.description != null && task.description!.isNotEmpty) ...[
                    Text(task.description!, style: AppTextStyles.bodyLarge),
                    const SizedBox(height: AppSpacing.m),
                  ],
                  _buildPrioritySelector(task),
                  const SizedBox(height: AppSpacing.m),
                  _buildDueDatePicker(task),
                  const Divider(height: AppSpacing.xl),
                  const Text('SubTasks', style: AppTextStyles.titleLarge),
                  const SizedBox(height: AppSpacing.s),
                  _buildSubTasks(task),
                  const Divider(height: AppSpacing.xl),
                  const Text('Comments', style: AppTextStyles.titleLarge),
                  const SizedBox(height: AppSpacing.s),
                ],
              ),
            ),
          ),
          _buildCommentsList(widget.taskId),
          SliverToBoxAdapter(
            child: _buildCommentInput(task),
          ),
        ],
      ),
    );
  }
}
