import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:convert';
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';

final connectivityProvider = StreamProvider<ConnectivityResult>((ref) {
  return Connectivity().onConnectivityChanged.map((event) => event.first);
});

enum OperationType { create, update, delete }

class OfflineOperation {
  final String id;
  final OperationType type;
  final String collectionPath;
  final String docId;
  final Map<String, dynamic>? data;
  final DateTime timestamp;

  OfflineOperation({
    required this.id,
    required this.type,
    required this.collectionPath,
    required this.docId,
    this.data,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'collectionPath': collectionPath,
        'docId': docId,
        'data': data,
        'timestamp': timestamp.toIso8601String(),
      };

  factory OfflineOperation.fromJson(Map<String, dynamic> json) {
    return OfflineOperation(
      id: json['id'],
      type: OperationType.values.byName(json['type']),
      collectionPath: json['collectionPath'],
      docId: json['docId'],
      data: json['data'] != null ? Map<String, dynamic>.from(json['data']) : null,
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}

class OfflineService {
  static const _queueBoxName = 'offline_queue';
  final FirebaseFirestore _firestore;
  late Box<String> _queueBox;
  StreamSubscription? _connectivitySub;
  bool _isSyncing = false;

  OfflineService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  Future<void> initialize() async {
    _queueBox = await Hive.openBox<String>(_queueBoxName);
    _connectivitySub = Connectivity().onConnectivityChanged.listen((results) {
      if (!results.contains(ConnectivityResult.none)) {
        _syncQueue();
      }
    });
  }

  Future<void> queueOperation(OperationType type, String collectionPath, String docId, [Map<String, dynamic>? data]) async {
    final op = OfflineOperation(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: type,
      collectionPath: collectionPath,
      docId: docId,
      data: data,
      timestamp: DateTime.now(),
    );
    await _queueBox.put(op.id, jsonEncode(op.toJson()));
  }

  Future<void> _syncQueue() async {
    if (_isSyncing || _queueBox.isEmpty) return;
    _isSyncing = true;

    try {
      final operations = _queueBox.values.map((s) => OfflineOperation.fromJson(jsonDecode(s))).toList()
        ..sort((a, b) => a.timestamp.compareTo(b.timestamp));

      for (final op in operations) {
        final docRef = _firestore.collection(op.collectionPath).doc(op.docId);
        try {
          switch (op.type) {
            case OperationType.create:
            case OperationType.update:
              await docRef.set(op.data!, SetOptions(merge: true));
              break;
            case OperationType.delete:
              await docRef.delete();
              break;
          }
          await _queueBox.delete(op.id);
        } catch (e) {
          // If a specific document fails (e.g. permission), we should probably log and remove to avoid endless loops
          await _queueBox.delete(op.id);
        }
      }
    } finally {
      _isSyncing = false;
    }
  }

  void dispose() {
    _connectivitySub?.cancel();
  }
}

final offlineServiceProvider = Provider<OfflineService>((ref) {
  final service = OfflineService();
  ref.onDispose(service.dispose);
  return service;
});
