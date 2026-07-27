import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:taskat/features/home/models/task_model.dart';

class FirebaseService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _tasks =>
      firestore.collection("tasks");

  Future<void> addTask(TaskModel task) async {
    await _tasks.doc(task.id).set(task.toJson());
  }

  Future<List<TaskModel>> getTasks() async {
    final snapshot = await _tasks.get();
    return snapshot.docs
        .map((doc) => TaskModel.fromJson(doc.data()))
        .toList();
  }

  Stream<List<TaskModel>> streamTasks() {
    return _tasks.snapshots().map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => TaskModel.fromJson(doc.data()),
              )
              .toList(),
        );
  }
  Future<void> deleteTask(String id) async {
    await _tasks.doc(id).delete();
  }

  Future<void> updateTask(TaskModel task) async {
    await _tasks.doc(task.id).update(task.toJson());
  }
}