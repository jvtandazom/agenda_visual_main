import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference tasks =
      FirebaseFirestore.instance.collection('tasks');

  Future<void> addTask(Map<String, dynamic> data) async {
    await tasks.add(data);
  }

  Stream<QuerySnapshot> getTasks() {
    return tasks.snapshots();
  }

  Future<void> deleteTask(String id) async {
    await tasks.doc(id).delete();
  }
}
