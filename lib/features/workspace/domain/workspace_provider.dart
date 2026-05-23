import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/workspace_repository.dart';
import 'workspace_model.dart';

part 'workspace_provider.g.dart';

@riverpod
WorkspaceRepository workspaceRepository(WorkspaceRepositoryRef ref) {
  return FirebaseWorkspaceRepository();
}

@riverpod
class CurrentWorkspaceId extends _$CurrentWorkspaceId {
  @override
  String build() {
    // Ideally from Hive or SharedPreferences
    return 'mock_workspace_1';
  }

  void setWorkspaceId(String id) {
    state = id;
  }
}

@riverpod
Stream<WorkspaceModel> currentWorkspace(CurrentWorkspaceRef ref) {
  final wsId = ref.watch(currentWorkspaceIdProvider);
  final repo = ref.watch(workspaceRepositoryProvider);
  return repo.watchWorkspace(wsId);
}
