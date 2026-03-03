import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crud/taskprovider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class HomeScreen2 extends StatefulWidget {
  HomeScreen2({super.key});

  @override
  State<HomeScreen2> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen2> {
  final titlecontroller = TextEditingController();
  final descriptioncontroller = TextEditingController();

  @override
  void initState() {
    Provider.of<Taskprovider>(context, listen: false).gettask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final pro = Provider.of<Taskprovider>(context);
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: true, title: Text('PROVIDER')),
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
                  if (pro.isediting) {
                    pro.updatetask(
                      titlecontroller.text,
                      descriptioncontroller.text,
                    );
                    titlecontroller.clear();
                    descriptioncontroller.clear();
                  } else {
                    pro.addtask(
                      titlecontroller.text,
                      descriptioncontroller.text,
                    );
                    titlecontroller.clear();
                    descriptioncontroller.clear();
                  }
                },
                child: Text(
                  pro.isediting ? 'update task' : 'Add Task',
                  style: TextStyle(fontSize: 25),
                ),
              ),
            ),

            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: pro.alltask.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color.fromARGB(255, 175, 221, 221),
                    margin: EdgeInsets.only(bottom: 20),
                    child: ListTile(
                      leading: Icon(Icons.task),
                      title: Text(
                        pro.alltask[index]["title"],
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        pro.alltask[index]["description"],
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
                              titlecontroller.text =
                                  pro.alltask[index]["title"];
                              descriptioncontroller.text =
                                  pro.alltask[index]["description"];
                              pro.startediting(pro.alltask[index]["id"]);
                            },
                            icon: Icon(Icons.edit),
                          ),
                          SizedBox(width: 5),
                          IconButton(
                            onPressed: () {
                              pro.deletask(pro.alltask[index]["id"]);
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
