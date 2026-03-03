import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crud/auth_home1.dart';
import 'package:firebase_crud/auth_home2.dart';
import 'package:firebase_crud/crud_auth_pro/providers/taskprovider.dart';
import 'package:firebase_crud/crud_auth_pro/screens/todohome.dart';
import 'package:firebase_crud/crud_auth_pro/screens/todohome_auth.dart';
import 'package:firebase_crud/firebase_options.dart';
import 'package:firebase_crud/home.dart';
import 'package:firebase_crud/home1.dart';
import 'package:firebase_crud/home2.dart';
import 'package:firebase_crud/loginscreen1.dart';
import 'package:firebase_crud/loginscreen2.dart';
import 'package:firebase_crud/loginscreen3.dart';

import 'package:firebase_crud/signup1.dart';
import 'package:firebase_crud/signup2.dart';
import 'package:firebase_crud/signup3.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider( create: (context) => Taskprovider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home:LoginScreen3 (),
      ),
    );
  }
}
