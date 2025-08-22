import 'dart:math';

import 'package:easy_splash_screen/easy_splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:ppp/SplashScreen.dart';
import 'package:ppp/widgets/auth_page.dart';

import './ScreenOne.dart';
import 'package:ppp/login.dart';

import 'Menu1.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const AplikasiKu());
}
final navigatorKey = GlobalKey<NavigatorState>();
class AplikasiKu extends StatelessWidget {
  const AplikasiKu({super.key});
  static final String title ='Firebase Auth';  

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // scaffoldBackgroundColor: const Color.fromARGB(252, 249, 198, 100),
        fontFamily: 'Poppins',
      ),
      home: 
      EasySplashScreen(
      logo: Image(image: AssetImage('assets/images/logo1.png')),
      navigator: MyApp()
    )
    );
  }
}
class MyApp extends StatelessWidget {
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {      
          if (snapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator());
          }
            else if (snapshot.hasData) {
            return ScreenOne();
          }
          else {
            return AuthPage();
          }
        },
      ),
    );
  }
}