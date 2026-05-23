import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../domain/task_model.dart';
import '../domain/sub_task.dart';
import '../../../services/offline_service.dart';

abstract class TaskRepository {
  Stream<List<TaskModel>> watchTasks({
    required String workspaceId,
    String? projectId,
    String? assigneeId,
    bool includeArchived = false,
  });
  Future<TaskModel> createTask(TaskModel task);
  Future<void> updateTask(TaskModel task);
  Future<void> deleteTask(String workspaceId, String taskId);
  Future<void> archiveTask(String workspaceId, String taskId);
  Future<void> updateTaskStatus(String workspaceId, String taskId, TaskStatus status);
  Future<void> reorderKanbanTasks(List<TaskModel> tasks);
  Future<void> addSubTask(String workspaceId, String taskId, SubTask sub);
  Future<void> toggleSubTask(String workspaceId, String taskId, String subId);
  Future<void> addAttachment(String workspaceId, String taskId, File file);
  Future<void> deleteAttachment(String workspaceId, String taskId, String url);
  Future<TaskModel?> getTaskById(String workspaceId, String taskId);
}

class FirebaseTaskRepository implements TaskRepository {
  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;
  final OfflineService _offlineService;

  FirebaseTaskRepository({
    FirebaseFirestore? firestore,
    FirebaseStorage? storage,
    OfflineService? offlineService,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _storage = storage ?? FirebaseStorage.instance,
        _offlineService = offlineService ?? OfflineService();

  Map<String, dynamic> _taskToJson(TaskModel task) {
    final json = task.toJson();

    if (json['dueDate'] != null) {
      json['dueDate'] = Timestamp.fromDate(DateTime.parse(json['dueDate'] as String));
    }
    if (json['reminderAt'] != null) {
      json['reminderAt'] = Timestamp.fromDate(DateTime.parse(json['reminderAt'] as String));
    }
    if (json['createdAt'] != null) {
      json['createdAt'] = Timestamp.fromDate(DateTime.parse(json['createdAt'] as String));
    }
    if (json['completedAt'] != null) {
      json['completedAt'] = Timestamp.fromDate(DateTime.parse(json['completedAt'] as String));
    }

    if (json['subTasks'] != null) {
      json['subTasks'] = (json['subTasks'] as List).map((sub) {
        if (sub is Map<String, dynamic>) {
          final modSub = Map<String, dynamic>.from(sub);
          if (modSub['completedAt'] != null) {
            modSub['completedAt'] = Timestamp.fromDate(DateTime.parse(modSub['completedAt'] as String));
          }
          return modSub;
        }
        return sub;
      }).toList();
    }

    if (json['recurrence'] != null && json['recurrence'] is Map<String, dynamic>) {
      final modRec = Map<String, dynamic>.from(json['recurrence'] as Map<String, dynamic>);
      if (modRec['endDate'] != null) {
        modRec['endDate'] = Timestamp.fromDate(DateTime.parse(modRec['endDate'] as String));
      }
      json['recurrence'] = modRec;
    }

    return json;
  }

  TaskModel _taskFromJson(Map<String, dynamic> source) {
    final json = Map<String, dynamic>.from(source);

    if (json['dueDate'] is Timestamp) {
      json['dueDate'] = (json['dueDate'] as Timestamp).toDate().toIso8601String();
    }
    if (json['reminderAt'] is Timestamp) {
      json['reminderAt'] = (json['reminderAt'] as Timestamp).toDate().toIso8601String();
    }
    if (json['createdAt'] is Timestamp) {
      json['createdAt'] = (json['createdAt'] as Timestamp).toDate().toIso8601String();
    }
    if (json['completedAt'] is Timestamp) {
      json['completedAt'] = (json['completedAt'] as Timestamp).toDate().toIso8601String();
    }

    if (json['subTasks'] != null) {
      json['subTasks'] = (json['subTasks'] as List).map((sub) {
        if (sub is Map<String, dynamic>) {
          final modifiableSub = Map<String, dynamic>.from(sub);
          if (modifiableSub['completedAt'] is Timestamp) {
            modifiableSub['completedAt'] = (modifiableSub['completedAt'] as Timestamp).toDate().toIso8601String();
          }
          return modifiableSub;
        }
        return sub;
      }).toList();
    }

    if (json['recurrence'] != null && json['recurrence'] is Map<String, dynamic>) {
      final modifiableRec = Map<String, dynamic>.from(json['recurrence'] as Map<String, dynamic>);
      if (modifiableRec['endDate'] is Timestamp) {
        modifiableRec['endDate'] = (modifiableRec['endDate'] as Timestamp).toDate().toIso8601String();
      }
      json['recurrence'] = modifiableRec;
    }

    return TaskModel.fromJson(json);
  }

  CollectionReference<Map<String, dynamic>> _tasksRef(String workspaceId) {
    return _firestore.collection('workspaces').doc(workspaceId).collection('tasks');
  }

  @override
  Stream<List<TaskModel>> watchTasks({
    required String workspaceId,
    String? projectId,
    String? assigneeId,
    bool includeArchived = false,
  }) {
    Query<Map<String, dynamic>> query = _tasksRef(workspaceId);

    if (projectId != null) {
      query = query.where('projectId', isEqualTo: projectId);
    }
    if (assigneeId != null) {
      query = query.where('assigneeId', isEqualTo: assigneeId);
    }
    if (!includeArchived) {
      query = query.where('isArchived', isEqualTo: false);
    }

    return query.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return _taskFromJson(data);
      }).toList();
    });
  }

  @override
  Future<TaskModel> createTask(TaskModel task) async {
    final json = _taskToJson(task);
    try {
      await _tasksRef(task.workspaceId).doc(task.id).set(json);
    } catch (e) {
      await _offlineService.queueOperation(
        OperationType.create, 
        'workspaces/${task.workspaceId}/tasks', 
        task.id, 
        json
      );
    }
    return task;
  }

  @override
  Future<void> updateTask(TaskModel task) async {
    final json = _taskToJson(task);
    try {
      await _tasksRef(task.workspaceId).doc(task.id).update(json);
    } catch (e) {
      await _offlineService.queueOperation(
        OperationType.update, 
        'workspaces/${task.workspaceId}/tasks', 
        task.id, 
        json
      );
    }
  }

  @override
  Future<void> deleteTask(String workspaceId, String taskId) async {
    try {
      await _tasksRef(workspaceId).doc(taskId).delete();
    } catch (e) {
      await _offlineService.queueOperation(
        OperationType.delete, 
        'workspaces/$workspaceId/tasks', 
        taskId
      );
    }
  }

  @override
  Future<void> archiveTask(String workspaceId, String taskId) async {
    try {
      await _tasksRef(workspaceId).doc(taskId).update({'isArchived': true});
    } catch (e) {
      await _offlineService.queueOperation(
        OperationType.update, 
        'workspaces/$workspaceId/tasks', 
        taskId, 
        {'isArchived': true}
      );
    }
  }

  @override
  Future<void> updateTaskStatus(String workspaceId, String taskId, TaskStatus status) async {
    try {
      await _tasksRef(workspaceId).doc(taskId).update({'status': status.name});
    } catch (e) {
      await _offlineService.queueOperation(
        OperationType.update, 
        'workspaces/$workspaceId/tasks', 
        taskId, 
        {'status': status.name}
      );
    }
  }

  @override
  Future<void> reorderKanbanTasks(List<TaskModel> tasks) async {
    if (tasks.isEmpty) return;
    
    final batch = _firestore.batch();
    for (final task in tasks) {
      final docRef = _tasksRef(task.workspaceId).doc(task.id);
      batch.update(docRef, _taskToJson(task));
    }
    await batch.commit();
  }

  @override
  Future<void> addSubTask(String workspaceId, String taskId, SubTask sub) async {
    final docRef = _tasksRef(workspaceId).doc(taskId);
    final docSnap = await docRef.get();
    if (!docSnap.exists) return;
    
    final task = _taskFromJson({...docSnap.data()!, 'id': docSnap.id});
    final updated = task.copyWith(subTasks: [...task.subTasks, sub]);
    await docRef.update({'subTasks': _taskToJson(updated)['subTasks']});
  }

  @override
  Future<void> toggleSubTask(String workspaceId, String taskId, String subId) async {
    final docRef = _tasksRef(workspaceId).doc(taskId);
    final docSnap = await docRef.get();
    if (!docSnap.exists) return;
    
    final task = _taskFromJson({...docSnap.data()!, 'id': docSnap.id});
    final updatedSubTasks = task.subTasks.map((s) {
      if (s.id == subId) {
        return s.copyWith(isCompleted: !s.isCompleted, completedAt: !s.isCompleted ? DateTime.now() : null);
      }
      return s;
    }).toList();
    
    final updated = task.copyWith(subTasks: updatedSubTasks);
    await docRef.update({'subTasks': _taskToJson(updated)['subTasks']});
  }

  @override
  Future<void> addAttachment(String workspaceId, String taskId, File file) async {
    final fileName = '${DateTime.now().millisecondsSinceEpoch}_${file.uri.pathSegments.last}';
    final ref = _storage.ref().child('workspaces/$workspaceId/tasks/$taskId/$fileName');
    await ref.putFile(file);
    final url = await ref.getDownloadURL();
    
    await _tasksRef(workspaceId).doc(taskId).update({
      'attachmentUrls': FieldValue.arrayUnion([url])
    });
  }

  @override
  Future<void> deleteAttachment(String workspaceId, String taskId, String url) async {
    try {
      final ref = _storage.refFromURL(url);
      await ref.delete();
    } catch (e) {
      // Ignored: File might not exist or URL is invalid
    }
    
    await _tasksRef(workspaceId).doc(taskId).update({
      'attachmentUrls': FieldValue.arrayRemove([url])
    });
  }

  @override
  Future<TaskModel?> getTaskById(String workspaceId, String taskId) async {
    final docSnap = await _tasksRef(workspaceId).doc(taskId).get();
    if (!docSnap.exists || docSnap.data() == null) return null;
    
    final data = docSnap.data()!;
    data['id'] = docSnap.id;
    return _taskFromJson(data);
  }
}
