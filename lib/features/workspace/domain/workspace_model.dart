import 'package:freezed_annotation/freezed_annotation.dart';

part 'workspace_model.freezed.dart';
part 'workspace_model.g.dart';

enum WorkspaceRole { owner, admin, member, viewer }

@freezed
class WorkspaceModel with _$WorkspaceModel {
  const factory WorkspaceModel({
    required String id,
    required String name,
    String? logoUrl,
    required String ownerId,
    required Map<String, WorkspaceRole> members,
    required DateTime createdAt,
    @Default('free') String plan,
  }) = _WorkspaceModel;

  factory WorkspaceModel.fromJson(Map<String, dynamic> json) =>
      _$WorkspaceModelFromJson(json);
}
