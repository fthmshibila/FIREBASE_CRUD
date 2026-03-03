import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var alltask = [];
  String? editingid;
  bool isediting = false;
  final titlecontroller = TextEditingController();
  final descriptioncontroller = TextEditingController();
  final ref = FirebaseFirestore.instance.collection('task');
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
                  // await FirebaseFirestore.instance
                  //     .collection('task')
                  //     .doc('task1')
                  //     .set({
                  //       'title': titlecontroller.text,
                  //       'description': descriptioncontroller.text,
                  //     });
                  if (isediting) {
                    await ref.doc(editingid).update({
                      "title": titlecontroller.text,
                      "description": descriptioncontroller.text,
                    });
                    titlecontroller.clear();
                    descriptioncontroller.clear();
                    Fluttertoast.showToast(msg: 'task updated');

                    isediting = false;
                    editingid = null;
                   
                  } else {
                   await ref.add({
                      'title': titlecontroller.text,
                      'description': descriptioncontroller.text,
                    });
                    Fluttertoast.showToast(msg: 'task added');
                    titlecontroller.clear();
                    descriptioncontroller.clear();
                  }

                  // await FirebaseFirestore.instance.collection('task').add({
                  //   'title': titlecontroller.text,
                  //   'description': descriptioncontroller.text,
                  // });
                },
                child: Text(
                  isediting ? 'update task' : 'Add Task',
                  style: TextStyle(fontSize: 25),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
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
              },
              child: Text('Get'),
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
                              await ref.doc(alltask[index]["id"]).delete();
                              setState(() {
                                alltask.removeAt(index);
                              });
                              Fluttertoast.showToast(msg: 'task deleted');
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
