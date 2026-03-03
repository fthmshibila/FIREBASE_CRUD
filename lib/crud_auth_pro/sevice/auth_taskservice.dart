import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crud/crud_auth_pro/models/taskmodel.dart';

class Taskservice {
  final ref = FirebaseFirestore.instance.collection('task');
  final auth = FirebaseAuth.instance;

  addtask(Taskmodel task) async {
    final uid = auth.currentUser!.uid;
    ref.add({
      'title': task.title,
      "description": task.description,
      "userid": uid,
    });
  }

  Future<List<Taskmodel>> gettask() async {
    final uid = auth.currentUser!.uid;
    //get only current user tasks
    final snapshot = await ref.where("userid", isEqualTo: uid).get();
    return snapshot.docs.map((doc) {
      return Taskmodel.fromMap(doc.data(), doc.id);
    }).toList();
  }
    updatetask(Taskmodel task) async{
       await ref.doc(task.id).update(task.tomap());
    }

    deletetask(String id) async {
      await ref.doc(id).delete();
    }
  }

