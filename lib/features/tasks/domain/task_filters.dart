import 'package:freezed_annotation/freezed_annotation.dart';
import 'task_model.dart';

part 'task_filters.freezed.dart';

enum DateRange { today, week, custom }
enum TaskSortBy { dateDesc, dateAsc, priorityDesc, titleAsc }

@freezed
class TaskFilters with _$TaskFilters {
  const TaskFilters._();

  const factory TaskFilters({
    String? projectId,
    String? assigneeId,
    TaskStatus? status,
    TaskPriority? priority,
    DateRange? dateRange,
    String? searchQuery,
    @Default(true) bool showCompleted,
    @Default(TaskSortBy.dateDesc) TaskSortBy sortBy,
  }) = _TaskFilters;

  List<TaskModel> apply(List<TaskModel> tasks) {
    var result = tasks;

    // 1. Filter by Project
    if (projectId != null) {
      result = result.where((t) => t.projectId == projectId).toList();
    }

    // 2. Filter by Assignee
    if (assigneeId != null) {
      result = result.where((t) => t.assigneeId == assigneeId).toList();
    }

    // 3. Filter by Status
    if (status != null) {
      result = result.where((t) => t.status == status).toList();
    } else if (!showCompleted) {
      result = result.where((t) => t.status != TaskStatus.done).toList();
    }

    // 4. Filter by Priority
    if (priority != null) {
      result = result.where((t) => t.priority == priority).toList();
    }

    // 5. Filter by Date Range
    if (dateRange != null) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      if (dateRange == DateRange.today) {
        result = result.where((t) {
          if (t.dueDate == null) return false;
          final d = t.dueDate!;
          return d.year == today.year && d.month == today.month && d.day == today.day;
        }).toList();
      } else if (dateRange == DateRange.week) {
        final endOfWeek = today.add(const Duration(days: 7));
        result = result.where((t) {
          if (t.dueDate == null) return false;
          return t.dueDate!.isAfter(today.subtract(const Duration(seconds: 1))) && 
                 t.dueDate!.isBefore(endOfWeek);
        }).toList();
      }
    }

    // 6. Search Query
    if (searchQuery != null && searchQuery!.trim().isNotEmpty) {
      final query = searchQuery!.toLowerCase();
      result = result.where((t) {
        return t.title.toLowerCase().contains(query) || 
               (t.description?.toLowerCase().contains(query) ?? false);
      }).toList();
    }

    // 7. Sort
    result.sort((a, b) {
      switch (sortBy) {
        case TaskSortBy.dateDesc:
          if (a.dueDate == null && b.dueDate == null) return b.createdAt.compareTo(a.createdAt);
          if (a.dueDate == null) return 1;
          if (b.dueDate == null) return -1;
          return b.dueDate!.compareTo(a.dueDate!);
        case TaskSortBy.dateAsc:
          if (a.dueDate == null && b.dueDate == null) return a.createdAt.compareTo(b.createdAt);
          if (a.dueDate == null) return 1;
          if (b.dueDate == null) return -1;
          return a.dueDate!.compareTo(b.dueDate!);
        case TaskSortBy.priorityDesc:
          return b.priority.index.compareTo(a.priority.index);
        case TaskSortBy.titleAsc:
          return a.title.toLowerCase().compareTo(b.title.toLowerCase());
      }
    });

    return result;
  }
}
