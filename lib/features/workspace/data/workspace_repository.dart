import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../../../core/errors/app_exception.dart';
import '../domain/workspace_model.dart';

abstract class WorkspaceRepository {
  Stream<WorkspaceModel> watchWorkspace(String workspaceId);
  Future<WorkspaceModel> createWorkspace(String name, String ownerId);
  Future<void> updateWorkspace(WorkspaceModel ws);
  Future<void> inviteMember(String workspaceId, String email);
  Future<void> removeMember(String workspaceId, String uid);
  Future<void> updateMemberRole(String workspaceId, String uid, WorkspaceRole role);
}

class FirebaseWorkspaceRepository implements WorkspaceRepository {
  final FirebaseFirestore _firestore;

  FirebaseWorkspaceRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Stream<WorkspaceModel> watchWorkspace(String workspaceId) {
    return _firestore
        .collection('workspaces')
        .doc(workspaceId)
        .snapshots()
        .map((doc) {
      if (!doc.exists) throw Exception('Workspace not found');
      final data = doc.data()!;
      if (data['createdAt'] is Timestamp) {
        data['createdAt'] = (data['createdAt'] as Timestamp).toDate().toIso8601String();
      }
      return WorkspaceModel.fromJson(data);
    });
  }

  @override
  Future<WorkspaceModel> createWorkspace(String name, String ownerId) async {
    try {
      final wsId = const Uuid().v4();
      final now = DateTime.now();
      
      final workspace = WorkspaceModel(
        id: wsId,
        name: name,
        ownerId: ownerId,
        members: {ownerId: WorkspaceRole.owner},
        createdAt: now,
      );

      final json = workspace.toJson();
      json['createdAt'] = Timestamp.fromDate(now);

      await _firestore.collection('workspaces').doc(wsId).set(json);
      
      // Update user's workspaces
      await _firestore.collection('users').doc(ownerId).update({
        'workspaceIds': FieldValue.arrayUnion([wsId])
      });
      
      return workspace;
    } on FirebaseException catch (e) {
      throw AppException.fromFirestore(e);
    } catch (e) {
      throw AppException.unknown(e.toString());
    }
  }

  @override
  Future<void> updateWorkspace(WorkspaceModel ws) async {
    try {
      final json = ws.toJson();
      json['createdAt'] = Timestamp.fromDate(ws.createdAt);
      await _firestore.collection('workspaces').doc(ws.id).update(json);
    } on FirebaseException catch (e) {
      throw AppException.fromFirestore(e);
    } catch (e) {
      throw AppException.unknown(e.toString());
    }
  }

  @override
  Future<void> inviteMember(String workspaceId, String email) async {
    // Basic mock implementation: query user by email, then add them.
    try {
      final qs = await _firestore.collection('users').where('email', isEqualTo: email).limit(1).get();
      if (qs.docs.isEmpty) throw Exception('User not found');
      
      final uid = qs.docs.first.id;
      await _firestore.collection('workspaces').doc(workspaceId).update({
        'members.$uid': WorkspaceRole.member.name,
      });
      await _firestore.collection('users').doc(uid).update({
        'workspaceIds': FieldValue.arrayUnion([workspaceId])
      });
    } on FirebaseException catch (e) {
      throw AppException.fromFirestore(e);
    } catch (e) {
      throw AppException.unknown(e.toString());
    }
  }

  @override
  Future<void> removeMember(String workspaceId, String uid) async {
    try {
      await _firestore.collection('workspaces').doc(workspaceId).update({
        'members.$uid': FieldValue.delete(),
      });
      await _firestore.collection('users').doc(uid).update({
        'workspaceIds': FieldValue.arrayRemove([workspaceId])
      });
    } on FirebaseException catch (e) {
      throw AppException.fromFirestore(e);
    } catch (e) {
      throw AppException.unknown(e.toString());
    }
  }

  @override
  Future<void> updateMemberRole(String workspaceId, String uid, WorkspaceRole role) async {
    try {
      await _firestore.collection('workspaces').doc(workspaceId).update({
        'members.$uid': role.name,
      });
    } on FirebaseException catch (e) {
      throw AppException.fromFirestore(e);
    } catch (e) {
      throw AppException.unknown(e.toString());
    }
  }
}
