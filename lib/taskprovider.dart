import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Taskprovider with ChangeNotifier {
  String? editingid;
  bool isediting = false;
  final ref = FirebaseFirestore.instance.collection('task');
  List alltask = [];
  void addtask(String title, String description) async {
    await ref.add({"title": title, "description": description});
    gettask();
    notifyListeners();
    Fluttertoast.showToast(msg: 'task added');
  }

  gettask() async {
    final snapshot = await ref.get();

    alltask = snapshot.docs.map((doc) {
      return {
        "id": doc.id,
        "title": doc["title"],
        "description": doc["description"],
      };
    }).toList();
    notifyListeners();
  }

  updatetask(String title, String description) async {
    await ref.doc(editingid).update({
      "title": title,
      "description": description,
    });
    editingid = null;
    isediting = false;
    gettask();
    notifyListeners();
    Fluttertoast.showToast(msg: 'task updated');
  }

  deletask(String id) async {
    await ref.doc(id).delete();
    gettask();
    notifyListeners();
    Fluttertoast.showToast(msg: 'task deleted');
  }

  startediting(String id) {
    isediting = true;
    editingid = id;
    notifyListeners();
  }
}
