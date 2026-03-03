import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crud/crud_auth_pro/providers/taskprovider.dart';
import 'package:firebase_crud/loginscreen1.dart';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class Screens extends StatefulWidget {
  Screens({super.key});

  @override
  State<Screens> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<Screens> {
  final titlecontroller = TextEditingController();
  final descriptioncontroller = TextEditingController();

  @override
  void initState() {
    Provider.of<Taskprovider>(context, listen: false).loadtask();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final pro = Provider.of<Taskprovider>(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        title: Text('PROVIDER'),
        actions: [
          IconButton(
            onPressed: () async {
              try {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return LoginScreen();
                    },
                  ),
                  (route) {
                    return false;
                  },
                );
                Fluttertoast.showToast(msg: 'logout successfull');
              } catch (e) {
                print('LOGOUT FAILED $e');
              }
            },
            icon: Icon(Icons.logout, size: 30),
          ),
        ],
      ),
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
                itemCount: pro.task.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color.fromARGB(255, 175, 221, 221),
                    margin: EdgeInsets.only(bottom: 20),
                    child: ListTile(
                      leading: Icon(Icons.task),
                      title: Text(
                        pro.task[index].title,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        pro.task[index].description,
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
                              titlecontroller.text = pro.task[index].title;
                              descriptioncontroller.text =
                                  pro.task[index].description;
                              pro.startediting(pro.task[index].id);
                            },
                            icon: Icon(Icons.edit),
                          ),
                          SizedBox(width: 5),
                          IconButton(
                            onPressed: () {
                              pro.deletetask(pro.task[index].id);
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
