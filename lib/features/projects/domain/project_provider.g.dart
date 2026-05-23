// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$projectRepositoryHash() => r'59167be763738f561cf1d17bbead2dc854f070b6';

/// See also [projectRepository].
@ProviderFor(projectRepository)
final projectRepositoryProvider =
    AutoDisposeProvider<ProjectRepository>.internal(
  projectRepository,
  name: r'projectRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$projectRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef ProjectRepositoryRef = AutoDisposeProviderRef<ProjectRepository>;
String _$projectsHash() => r'f23004541927136825a5bf104376965fbecc5fb8';

/// See also [projects].
@ProviderFor(projects)
final projectsProvider = AutoDisposeStreamProvider<List<ProjectModel>>.internal(
  projects,
  name: r'projectsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$projectsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef ProjectsRef = AutoDisposeStreamProviderRef<List<ProjectModel>>;
String _$selectedProjectHash() => r'a3a9b7bd8a63d10a2ed779f12ce42df094f1d363';

/// See also [SelectedProject].
@ProviderFor(SelectedProject)
final selectedProjectProvider =
    AutoDisposeNotifierProvider<SelectedProject, String?>.internal(
  SelectedProject.new,
  name: r'selectedProjectProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$selectedProjectHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SelectedProject = AutoDisposeNotifier<String?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
