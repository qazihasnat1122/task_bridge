import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/workspace_provider.dart';

class WorkspaceScreen extends ConsumerWidget {
  const WorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspaceAsync = ref.watch(currentWorkspaceProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workspace Details'),
      ),
      body: workspaceAsync.when(
        data: (workspace) {
          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              if (workspace.logoUrl != null)
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(workspace.logoUrl!),
                )
              else
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Theme.of(context).primaryColor,
                  child: Text(
                    workspace.name.substring(0, 1).toUpperCase(),
                    style: const TextStyle(fontSize: 32, color: Colors.white),
                  ),
                ),
              const SizedBox(height: 16),
              Text(
                workspace.name,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ListTile(
                leading: const Icon(Icons.people),
                title: const Text('Members'),
                trailing: Text('${workspace.members.length}'),
                onTap: () {
                  // Navigate to members screen
                  // context.push('/workspace/members');
                },
              ),
              ListTile(
                leading: const Icon(Icons.star),
                title: const Text('Current Plan'),
                trailing: Text(workspace.plan.toUpperCase()),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  // Show invite dialog
                },
                icon: const Icon(Icons.person_add),
                label: const Text('Invite Member'),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }
}
