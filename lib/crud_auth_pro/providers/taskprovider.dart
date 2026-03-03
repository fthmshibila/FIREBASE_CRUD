import 'package:firebase_crud/crud_auth_pro/models/taskmodel.dart';
import 'package:firebase_crud/crud_auth_pro/sevice/auth_taskservice.dart';
import 'package:flutter/material.dart';

class Taskprovider with ChangeNotifier {
  String? editingid;
  bool isediting = false;
  List task =[

 ];
  Taskservice taskservice = Taskservice();
  addtask(String title, String description) async {
    await taskservice.addtask(
      Taskmodel(id: "", title: title, description: description),
    );
    loadtask();
  }

  loadtask() async {
    task = await taskservice.gettask();
    notifyListeners();
  }

  updatetask(String title, String description) async {
    await taskservice.updatetask(
      Taskmodel(id: editingid!, title: title, description: description),
    );
    isediting = false;
    editingid = null;
    loadtask();
  }

  deletetask(String id) async {
    await taskservice.deletetask(id);
    loadtask();
  }

  startediting(String id) {
    isediting = true;
    editingid = id;
    notifyListeners();
  }
}
