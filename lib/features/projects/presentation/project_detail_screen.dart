import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

import '../domain/project_provider.dart';
import '../../tasks/presentation/task_list_screen.dart';
import '../../tasks/presentation/kanban_board_screen.dart';

class ProjectDetailScreen extends ConsumerStatefulWidget {
  final String projectId;

  const ProjectDetailScreen({super.key, required this.projectId});

  @override
  ConsumerState<ProjectDetailScreen> createState() => _ProjectDetailScreenState();
}

class _ProjectDetailScreenState extends ConsumerState<ProjectDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Color _parseColor(String colorString) {
    try {
      return Color(int.parse(colorString.replaceAll('#', '0xFF')));
    } catch (e) {
      return AppColors.primary;
    }
  }
  
  Widget _buildIcon(String iconString) {
    if (iconString.length <= 2) {
      return Text(iconString, style: const TextStyle(fontSize: 32));
    }
    return const Icon(Icons.folder, color: Colors.white, size: 32);
  }

  @override
  Widget build(BuildContext context) {
    final projectsAsync = ref.watch(projectsProvider);
    
    return projectsAsync.when(
      data: (projects) {
        final projectOpt = projects.where((p) => p.id == widget.projectId).toList();
        if (projectOpt.isEmpty) {
          return const Scaffold(body: Center(child: Text('Project not found')));
        }
        final project = projectOpt.first;
        final projectColor = _parseColor(project.color);
        
        return Scaffold(
          body: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                SliverAppBar(
                  expandedHeight: 220,
                  pinned: true,
                  backgroundColor: projectColor,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => context.pop(),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    title: innerBoxIsScrolled 
                        ? Text(project.name, style: const TextStyle(color: Colors.white)) 
                        : null,
                    background: Container(
                      color: projectColor,
                      padding: const EdgeInsets.fromLTRB(AppSpacing.l, 60, AppSpacing.l, AppSpacing.l + 48),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              _buildIcon(project.icon),
                              const SizedBox(width: AppSpacing.s),
                              Expanded(
                                child: Text(
                                  project.name,
                                  style: AppTextStyles.headlineMedium.copyWith(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                          if (project.description != null && project.description!.isNotEmpty) ...[
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              project.description!,
                              style: AppTextStyles.bodyMedium.copyWith(color: Colors.white70),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                          const SizedBox(height: AppSpacing.m),
                          Row(
                            children: [
                              const Icon(Icons.people, color: Colors.white70, size: 16),
                              const SizedBox(width: AppSpacing.xs),
                              Text(
                                '${project.memberIds.length} members',
                                style: AppTextStyles.labelSmall.copyWith(color: Colors.white70),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  bottom: TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    indicatorColor: Colors.white,
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.white70,
                    tabs: const [
                      Tab(text: 'Tasks'),
                      Tab(text: 'Board'),
                      Tab(text: 'Files'),
                      Tab(text: 'Activity'),
                    ],
                  ),
                ),
              ];
            },
            body: TabBarView(
              controller: _tabController,
              children: [
                TaskListScreen(projectId: widget.projectId),
                KanbanBoardScreen(projectId: widget.projectId),
                const Center(child: Text('Files Content')),
                const Center(child: Text('Activity Content')),
              ],
            ),
          ),
        );
      },
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
    );
  }
}
