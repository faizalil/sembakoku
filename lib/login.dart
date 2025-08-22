// ignore_for_file: prefer_const_constructors, non_constant_identifier_names

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ppp/ScreenOne.dart';
import 'package:ppp/SignIn.dart';
import 'package:ppp/main.dart';
import 'package:ppp/widgets/ErorMessage.dart';
import 'package:email_validator/email_validator.dart';
import 'package:ppp/widgets/input_widget.dart';

class Login extends StatefulWidget {
  //Membuat Function
  final VoidCallback onClickedSignUp;
  const Login({super.key, required this.onClickedSignUp});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController EmailControler = TextEditingController();
  TextEditingController PasswordControler = TextEditingController();
  @override

  void dispose() {
    EmailControler.dispose();
    PasswordControler.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromRGBO(252, 249, 198, 1),
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Image(
                  width: 200,
                  image: AssetImage(
                    'assets/images/logo1.png',
                  )),
              SizedBox(height: 15),
                    InputWidget(title: 'Email Adress',controler: EmailControler, isHide: false),
                    InputWidget(title: 'Password', controler: PasswordControler, isHide: true),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Container(
                  height: 35,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(30))),
                  child: ElevatedButton(
                    onPressed: () {
                      SignIn();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromRGBO(223, 175, 73, 1),
                      minimumSize: const Size.fromHeight(60),
                    ),
                    child: Text(
                      'Login Account',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              ),
              const Text(
                'dont have an account ? ',
                style: TextStyle(color: Colors.black),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => Register(
                              onClickedSignUp: (widget.onClickedSignUp),
                            )),
                  );
                },
                child: const Text('SignUp',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.black)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Future SignIn() async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: EmailControler.text.trim(),
          password: PasswordControler.text.trim());
    } on FirebaseAuthException catch (e) {
      await erormessage(context, e.message.toString());
    } on FirebaseException catch (e) {
      print(e);
    }
    navigatorKey.currentState!.popUntil((route) => route.isFirst);
  }
}
