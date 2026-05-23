import 'package:flutter_test/flutter_test.dart';
import 'package:task_bridge/features/tasks/domain/task_filters.dart';
import 'package:task_bridge/features/tasks/domain/task_model.dart';

void main() {
  group('TaskFilters', () {
    late List<TaskModel> sampleTasks;
    
    setUp(() {
      final now = DateTime.now();
      sampleTasks = [
        TaskModel(
          id: '1',
          title: 'Task 1',
          workspaceId: 'ws1',
          projectId: 'p1',
          creatorId: 'u1',
          status: TaskStatus.todo,
          priority: TaskPriority.high,
          createdAt: now,
        ),
        TaskModel(
          id: '2',
          title: 'Task 2',
          workspaceId: 'ws1',
          projectId: 'p2',
          creatorId: 'u1',
          status: TaskStatus.done,
          priority: TaskPriority.low,
          createdAt: now,
        ),
        TaskModel(
          id: '3',
          title: 'Urgent Task',
          workspaceId: 'ws1',
          projectId: 'p1',
          creatorId: 'u1',
          assigneeId: 'u2',
          status: TaskStatus.inProgress,
          priority: TaskPriority.urgent,
          createdAt: now,
        ),
      ];
    });

    test('Filter by Project ID', () {
      const filters = TaskFilters(projectId: 'p1');
      final result = filters.apply(sampleTasks);
      
      expect(result.length, 2);
      expect(result.every((t) => t.projectId == 'p1'), isTrue);
    });

    test('Filter by Status', () {
      const filters = TaskFilters(status: TaskStatus.done, showCompleted: true);
      final result = filters.apply(sampleTasks);
      
      expect(result.length, 1);
      expect(result.first.id, '2');
    });

    test('Hide Completed Tasks', () {
      const filters = TaskFilters(showCompleted: false);
      final result = filters.apply(sampleTasks);
      
      expect(result.length, 2);
      expect(result.any((t) => t.status == TaskStatus.done), isFalse);
    });

    test('Search Query', () {
      const filters = TaskFilters(searchQuery: 'Urgent');
      final result = filters.apply(sampleTasks);
      
      expect(result.length, 1);
      expect(result.first.id, '3');
    });

    test('Sort by Priority Descending', () {
      const filters = TaskFilters(sortBy: TaskSortBy.priorityDesc, showCompleted: true);
      final result = filters.apply(sampleTasks);
      
      expect(result.length, 3);
      expect(result[0].id, '3'); // urgent
      expect(result[1].id, '1'); // high
      expect(result[2].id, '2'); // low
    });
  });
}
