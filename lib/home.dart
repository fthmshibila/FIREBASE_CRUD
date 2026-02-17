import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> title = ['task1', 'task2', 'task3', 'task4'];

  List<String> subtitle = [
    'description1',
    'description2',
    'description3',
    'description4',
  ];
  var alltask = [];
  TextEditingController titlecontroller = TextEditingController();

  TextEditingController descriptioncontroller = TextEditingController();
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

                  await FirebaseFirestore.instance.collection('task').add({
                    'title': titlecontroller.text,
                    'description': descriptioncontroller.text,
                  });
                },
                child: Text('Add Task', style: TextStyle(fontSize: 25)),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                 alltask.clear();
                var sample;
                final tasks = await ref.get();
                for (var task in tasks.docs) {
                  //print(task.data());
                  sample = task.data();
                  alltask.add(sample);
                }
                setState(() {});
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
                          Icon(Icons.edit),
                          SizedBox(width: 5),
                          Icon(Icons.delete),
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
