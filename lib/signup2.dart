import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crud/home.dart';
import 'package:firebase_crud/home1.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class SignupScreen2 extends StatefulWidget {
  const SignupScreen2({super.key});

  @override
  State<SignupScreen2> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen2> {
  bool ishidden = false;
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  @override
  @override
void dispose() {
  emailcontroller.dispose();
  passwordcontroller.dispose();
  super.dispose();
}

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: true),
      body: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Signup',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 30),
            ),
            SizedBox(height: 30),
            TextFormField(
              controller: emailcontroller,
              decoration: InputDecoration(
                hintText: 'Email',
                hintStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            SizedBox(height: 30),
            TextFormField(
              controller: passwordcontroller,
              decoration: InputDecoration(
                hintText: 'Password',
                hintStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                prefixIcon: Icon(Icons.lock),
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: ishidden
                      ? Icon(Icons.visibility)
                      : Icon(Icons.visibility_off),
                ),
              ),
            ),
            SizedBox(height: 30),
            signupuser(context, emailcontroller, passwordcontroller)
          ],
        ),
      ),
    );
  }
}

 signupuser(BuildContext context,
TextEditingController emailcontroller,
  TextEditingController passwordcontroller,

) {
  return ElevatedButton(
    onPressed: () async {
      if (emailcontroller.text.isEmpty || passwordcontroller.text.isEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('please fill all fields')));
        return;
      }
      try {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailcontroller.text.trim(),
          password: passwordcontroller.text.trim(),
        );

        Fluttertoast.showToast(msg: 'Account created succesfully');

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return HomeScreen1();
            },
          ),
        );
      } catch (e) {
        print('signup failed ${e.toString()}');

        Fluttertoast.showToast(msg: 'SIGNUP FAILED');
      }
    },
    child: Text(
      'Signup',
      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 30),
    ),
  );
}
