import 'package:freezed_annotation/freezed_annotation.dart';
import 'sub_task.dart';
import 'recurrence_rule.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

enum TaskStatus { todo, inProgress, review, done }
enum TaskPriority { none, low, medium, high, urgent }

@freezed
class TaskModel with _$TaskModel {
  const factory TaskModel({
    required String id,
    required String title,
    String? description,
    required String workspaceId,
    String? projectId,
    required String creatorId,
    String? assigneeId,
    required TaskStatus status,
    required TaskPriority priority,
    DateTime? dueDate,
    DateTime? reminderAt,
    required DateTime createdAt,
    DateTime? completedAt,
    @Default([]) List<String> tagIds,
    @Default([]) List<SubTask> subTasks,
    @Default([]) List<String> attachmentUrls,
    RecurrenceRule? recurrence,
    int? estimatedMinutes,
    int? actualMinutes,
    @Default(0) int commentCount,
    @Default(false) bool isArchived,
    String? parentTaskId,
  }) = _TaskModel;

  factory TaskModel.fromJson(Map<String, dynamic> json) =>
      _$TaskModelFromJson(json);
}
