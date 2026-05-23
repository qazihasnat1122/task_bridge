// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workspace_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$workspaceRepositoryHash() =>
    r'4063b3e4a47b2e455d8b22dbc6e4f82bd1109ec4';

/// See also [workspaceRepository].
@ProviderFor(workspaceRepository)
final workspaceRepositoryProvider =
    AutoDisposeProvider<WorkspaceRepository>.internal(
  workspaceRepository,
  name: r'workspaceRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$workspaceRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef WorkspaceRepositoryRef = AutoDisposeProviderRef<WorkspaceRepository>;
String _$currentWorkspaceHash() => r'06c0322495555cfd3b74c69016c42da3d529e3b2';

/// See also [currentWorkspace].
@ProviderFor(currentWorkspace)
final currentWorkspaceProvider =
    AutoDisposeStreamProvider<WorkspaceModel>.internal(
  currentWorkspace,
  name: r'currentWorkspaceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentWorkspaceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CurrentWorkspaceRef = AutoDisposeStreamProviderRef<WorkspaceModel>;
String _$currentWorkspaceIdHash() =>
    r'fd7ea8eadf92306681a62f946f63e81a4a2bc423';

/// See also [CurrentWorkspaceId].
@ProviderFor(CurrentWorkspaceId)
final currentWorkspaceIdProvider =
    AutoDisposeNotifierProvider<CurrentWorkspaceId, String>.internal(
  CurrentWorkspaceId.new,
  name: r'currentWorkspaceIdProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentWorkspaceIdHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CurrentWorkspaceId = AutoDisposeNotifier<String>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
