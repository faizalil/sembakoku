// import 'dart:ffi';

// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:ppp/SignUp.dart';

// class AuthHandler {
//   final String email;
//   final String Password;
//   final FirebaseAuth _auth =FirebaseAuth.instance;
//   AuthHandler({
//     this.email = "",
//     this.Password =""
//   });

//   Future <Map<String, dynamic>> signin() async{

//       try {
//         final AuthResult = await _auth.signInWithEmailAndPassword(
//           email: email,
//           password: Password
//           );
//           return{
//             "isvalid" : true,
//             "data" : User
//           };
//       } catch (err) {
//         return{
//           "isvalid" : false,
//           "data" : err
//         };
        
//       }
//     }
//     Future<Void> SignUp() async => await _auth.Signup();
//   }
  
//   class Signup {
//     String nama = "";
//   }