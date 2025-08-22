import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ppp/login.dart';

class NavBar extends StatefulWidget {
  String? nama;
  String? email;
  NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  void initState(){
    super.initState();
    getdata();
  }
  getdata() async{
    User user = FirebaseAuth.instance.currentUser!;
    final DocumentSnapshot users = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
    setState(() {
      widget.nama = users.get('name');
      widget.email = users.get('email');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children:  [ 
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: Colors.green
            ),
            accountName: Text(widget.nama.toString()), accountEmail: Text(widget.email.toString()),
          currentAccountPicture: CircleAvatar(
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(100)),
              child: Image(image: AssetImage('assets/images/Foto.jpg'),
              fit: BoxFit.cover,
              width: 90,
              height: 90,
              ),
            ),
          ),
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Setting'),
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: InkWell(
              onTap: () => FirebaseAuth.instance.signOut(),
              child: Text('LogOut')),

          )
        ],
      ),
    );
  }
}