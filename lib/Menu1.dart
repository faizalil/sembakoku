// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:ppp/SignIn.dart';
import 'package:ppp/SignIn.dart';
import 'package:ppp/login.dart';

class Menu1 extends StatelessWidget {
  const Menu1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(252, 249, 198, 1),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Image(
                 width: 240,
                 height: 240,
                 image: AssetImage(
                   'assets/images/logo1.png',

                 ),
                 ),
          //padding untuk Jarak
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Container(
                height: 40,
                width: 200,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(100))),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login(onClickedSignUp: () {},)),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(60)),
                    backgroundColor: Color.fromRGBO(223, 175, 73, 1),
                    minimumSize: const Size.fromHeight(60),
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(fontFamily: 'assets/fonts/unique-biasa.ttf', fontSize: 16 ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Container(
              height: 40,
              width: 200,
              decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(60))),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Register(onClickedSignUp: () {},)),
                  );
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(60)),
                  backgroundColor: const Color.fromRGBO(223, 175, 73, 1),
                  minimumSize: const Size.fromHeight(60),
                ),
                child: const Text(
                  'Register',
                  style: TextStyle(fontFamily: 'assets/fonts/unique-biasa.ttf', fontSize: 16),
                  
                ),
              ),
            ),
          ]),
        ));
  }
}
