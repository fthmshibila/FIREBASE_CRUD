import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class HomeScreen1 extends StatefulWidget {
  HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen1> {
  var alltask = [];
  String? editingid;
  bool isediting = false;
  final titlecontroller = TextEditingController();
  final descriptioncontroller = TextEditingController();
  final ref = FirebaseFirestore.instance.collection('task');

  void addtask() async {
    await ref.add({
      'title': titlecontroller.text,
      'description': descriptioncontroller.text,
    });
    Fluttertoast.showToast(msg: 'task added');
    titlecontroller.clear();
    descriptioncontroller.clear();
    gettask();
  }

  void gettask() async {
    alltask.clear();

    final tasks = await ref.get();

    setState(() {
      for (var task in tasks.docs) {
        alltask.add({
          "id": task.id,
          "title": task["title"],
          "description": task["description"],
        });
      }
    });
  }

  void updatetask() async {
    await ref.doc(editingid).update({
      "title": titlecontroller.text,
      "description": descriptioncontroller.text,
    });
    titlecontroller.clear();
    descriptioncontroller.clear();
    Fluttertoast.showToast(msg: 'task updated');

    isediting = false;
    editingid = null;
   
    gettask();
  }

  void deletetask(String id, int index) async {
    await ref.doc(alltask[index]["id"]).delete();
    setState(() {
      alltask.removeAt(index);
    });
    Fluttertoast.showToast(msg: 'task deleted');
  }

  @override
  void initState() {
    gettask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: true),
      body: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Home',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 30),
            ),
            SizedBox(height: 30),
            TextFormField(
              controller: titlecontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              controller: descriptioncontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () async {
                  if (isediting) {
                    updatetask();
                  } else {
                    addtask();
                  }
                },
                child: Text(
                  isediting ? 'update task' : 'Add Task',
                  style: TextStyle(fontSize: 25),
                ),
              ),
            ),

            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: alltask.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color.fromARGB(255, 175, 221, 221),
                    margin: EdgeInsets.only(bottom: 20),
                    child: ListTile(
                      leading: Icon(Icons.task),
                      title: Text(
                        alltask[index]["title"],
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        alltask[index]["description"],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () async {
                              setState(() {
                                editingid = alltask[index]["id"];
                                isediting = true;
                              });
                              titlecontroller.text = alltask[index]["title"];
                              descriptioncontroller.text =
                                  alltask[index]["description"];
                            },
                            icon: Icon(Icons.edit),
                          ),
                          SizedBox(width: 5),
                          IconButton(
                            onPressed: () async {
                              deletetask(alltask[index]["id"], index);
                            },
                            icon: Icon(Icons.delete),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
