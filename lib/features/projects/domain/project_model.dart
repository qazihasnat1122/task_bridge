import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_model.freezed.dart';
part 'project_model.g.dart';

@freezed
class ProjectModel with _$ProjectModel {
  const factory ProjectModel({
    required String id,
    required String workspaceId,
    required String name,
    String? description,
    required String color,
    required String icon,
    required String ownerId,
    @Default([]) List<String> memberIds,
    @Default(false) bool isArchived,
    required DateTime createdAt,
    DateTime? dueDate,
  }) = _ProjectModel;

  factory ProjectModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectModelFromJson(json);
}
