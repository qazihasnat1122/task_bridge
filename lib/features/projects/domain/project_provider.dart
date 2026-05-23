import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../workspace/domain/workspace_provider.dart';
import '../data/project_repository.dart';
import 'project_model.dart';

part 'project_provider.g.dart';

@riverpod
ProjectRepository projectRepository(ProjectRepositoryRef ref) {
  return FirebaseProjectRepository();
}

@riverpod
Stream<List<ProjectModel>> projects(ProjectsRef ref) {
  final wsId = ref.watch(currentWorkspaceIdProvider);
  final repo = ref.watch(projectRepositoryProvider);
  return repo.watchProjects(wsId);
}

@riverpod
class SelectedProject extends _$SelectedProject {
  @override
  String? build() => null;

  void select(String? id) => state = id;
}
