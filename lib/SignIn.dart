import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ppp/ScreenOne.dart';
import 'package:ppp/login.dart';
import 'package:ppp/main.dart';
import 'package:ppp/widgets/ErorMessage.dart';
import 'package:ppp/widgets/input_widget.dart';

class Register extends StatefulWidget {
  final Function() onClickedSignUp;
  const Register({super.key, required this.onClickedSignUp});

  @override
  State<Register> createState() => _RegisterState();
}
class _RegisterState extends State<Register> {
  TextEditingController Fullname = TextEditingController();
  TextEditingController EmailControler = TextEditingController();
  TextEditingController PasswordControler = TextEditingController();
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
            body: Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(50, 80, 50, 40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const Text(
                      'CreateAcount',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 25,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 25),
                    InputWidget(title: 'Fullname',controler: Fullname, isHide: false),
                    InputWidget(title: 'Email Adress',controler: EmailControler, isHide: false),
                    InputWidget(title: 'Password', controler: PasswordControler, isHide: true),

                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                      signUp();
                    },
                      style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromRGBO(223, 175, 73, 1),
                          minimumSize: const Size.fromHeight(40),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          )),
                      child: const Text(
                        'Create Account',
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'Alredy Have Account ? ',
                          style: TextStyle(color: Colors.black),
                        ),
                        Text(
                          'SignUp',
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )));
  }

  Future signUp() async {
    showDialog(context: context, 
    barrierDismissible: false,
    builder: (context) => const Center(child: CircularProgressIndicator(),
    ));
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: EmailControler.text.toLowerCase().trim(),
        password: PasswordControler.text.trim(),
      );
      final User? user = FirebaseAuth.instance.currentUser;
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user!.uid)
          .set({'id': user.uid, 'name': Fullname.text, 'email': user.email});
    } on FirebaseAuthException catch (e) {
      print(e);
      await erormessage(context, '${e.message.toString()} !');
    }

    navigatorKey.currentState!.popUntil((route) => route.isFirst);
  }
}
