import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crud/crud_auth_pro/screens/todohome_auth.dart';
import 'package:firebase_crud/home.dart';
import 'package:firebase_crud/signup1.dart';
import 'package:firebase_crud/signup3.dart';
import 'package:flutter/material.dart';

class LoginScreen3 extends StatefulWidget {
  LoginScreen3({super.key});

  @override
  State<LoginScreen3> createState() => _loginScreenState();
}

class _loginScreenState extends State<LoginScreen3> {
  bool ishidden = true;
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Login',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 30),
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: emailcontroller,
                decoration: InputDecoration(
                  hintText: 'Email',
                  hintStyle: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 30),
              TextFormField(
                controller: passwordcontroller,
                obscureText: ishidden,
                decoration: InputDecoration(
                  hintText: 'Password',
                  hintStyle: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        ishidden = !ishidden;
                      });
                    },
                    icon: ishidden
                        ? Icon(Icons.visibility_off)
                        : Icon(Icons.visibility),
                  ),
                ),
              ),
              SizedBox(height: 30),
               loginscreen(context, emailcontroller, passwordcontroller),
              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return SignupScreenauth();
                        },
                      ),
                    );
                  },
                  child: Text(
                    'Create Account',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 25),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

loginscreen(BuildContext context,
TextEditingController emailcontroller,
TextEditingController passwordcontroller,
) {
  return ElevatedButton(
    onPressed: () async {
      if (emailcontroller.text.isEmpty || passwordcontroller.text.isEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('pls fill all fields')));
        return;
      }
      try {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: emailcontroller.text,
          password: passwordcontroller.text,
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return Authscreen();
            },
          ),
        );
      } on FirebaseAuthException catch (e) {
        print('login failed $e');
      } catch (e) {
        print('sum other error');
      }
    },
    child: Text(
      'Login',
      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 30),
    ),
  );
}
