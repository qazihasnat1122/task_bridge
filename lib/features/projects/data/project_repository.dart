import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/project_model.dart';

abstract class ProjectRepository {
  Stream<List<ProjectModel>> watchProjects(String workspaceId);
  Future<ProjectModel> createProject(ProjectModel project);
  Future<void> updateProject(ProjectModel project);
  Future<void> archiveProject(String workspaceId, String projectId);
  Future<void> deleteProject(String workspaceId, String projectId);
  Future<Map<String, int>> getProjectStats(String workspaceId, String projectId);
}

class FirebaseProjectRepository implements ProjectRepository {
  final FirebaseFirestore _firestore;

  FirebaseProjectRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  Map<String, dynamic> _serializeDates(Map<String, dynamic> json) {
    final map = Map<String, dynamic>.from(json);
    if (map['createdAt'] != null) {
      map['createdAt'] = Timestamp.fromDate(DateTime.parse(map['createdAt'] as String));
    }
    if (map['dueDate'] != null) {
      map['dueDate'] = Timestamp.fromDate(DateTime.parse(map['dueDate'] as String));
    }
    return map;
  }

  Map<String, dynamic> _deserializeDates(Map<String, dynamic> data) {
    final map = Map<String, dynamic>.from(data);
    if (map['createdAt'] is Timestamp) {
      map['createdAt'] = (map['createdAt'] as Timestamp).toDate().toIso8601String();
    }
    if (map['dueDate'] is Timestamp) {
      map['dueDate'] = (map['dueDate'] as Timestamp).toDate().toIso8601String();
    }
    return map;
  }

  @override
  Stream<List<ProjectModel>> watchProjects(String workspaceId) {
    return _firestore
        .collection('workspaces')
        .doc(workspaceId)
        .collection('projects')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = _deserializeDates(doc.data());
        data['id'] = doc.id; // Ensure ID matches the document ID
        return ProjectModel.fromJson(data);
      }).toList();
    });
  }

  @override
  Future<ProjectModel> createProject(ProjectModel project) async {
    final docRef = _firestore
        .collection('workspaces')
        .doc(project.workspaceId)
        .collection('projects')
        .doc(project.id);
    
    final data = _serializeDates(project.toJson());
    await docRef.set(data);
    return project;
  }

  @override
  Future<void> updateProject(ProjectModel project) async {
    final docRef = _firestore
        .collection('workspaces')
        .doc(project.workspaceId)
        .collection('projects')
        .doc(project.id);
    
    final data = _serializeDates(project.toJson());
    await docRef.update(data);
  }

  @override
  Future<void> archiveProject(String workspaceId, String projectId) async {
    await _firestore
        .collection('workspaces')
        .doc(workspaceId)
        .collection('projects')
        .doc(projectId)
        .update({'isArchived': true});
  }

  @override
  Future<void> deleteProject(String workspaceId, String projectId) async {
    await _firestore
        .collection('workspaces')
        .doc(workspaceId)
        .collection('projects')
        .doc(projectId)
        .delete();
  }

  @override
  Future<Map<String, int>> getProjectStats(String workspaceId, String projectId) async {
    final snapshot = await _firestore
        .collection('workspaces')
        .doc(workspaceId)
        .collection('tasks')
        .where('projectId', isEqualTo: projectId)
        .get();

    int total = snapshot.docs.length;
    int done = 0;
    int overdue = 0;
    int inProgress = 0;
    
    final now = DateTime.now();

    for (var doc in snapshot.docs) {
      final data = doc.data();
      final status = data['status'] as String?;
      
      if (status == 'done') {
        done++;
      } else if (status == 'inProgress') {
        inProgress++;
      }
      
      if (status != 'done') {
        final dueData = data['dueDate'];
        DateTime? dueDate;
        
        if (dueData is Timestamp) {
          dueDate = dueData.toDate();
        } else if (dueData is String) {
          dueDate = DateTime.tryParse(dueData);
        }
        
        if (dueDate != null && dueDate.isBefore(now)) {
          overdue++;
        }
      }
    }
    
    return {
      'total': total,
      'done': done,
      'overdue': overdue,
      'inProgress': inProgress,
    };
  }
}
