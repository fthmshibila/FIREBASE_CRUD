import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_crud/crud_auth_pro/models/taskmodel.dart';

class Taskservice {
  final ref = FirebaseFirestore.instance.collection('task');

  addtask(Taskmodel task) async {
    await ref.add(task.tomap());
  }

  Future<List<Taskmodel>> gettask() async {
    final snapshot = await ref.get();
    return snapshot.docs.map((doc) {
      return Taskmodel.fromMap(doc.data(), doc.id);
    }).toList();
  }

  updatetask(Taskmodel task) {
    ref.doc(task.id).update(task.tomap());
  }

  deletetask(String id) async {
    await ref.doc(id).delete();
  }
  
}
