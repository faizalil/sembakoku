import 'package:flutter/material.dart';

Future<void>erormessage(BuildContext context, String eroress)async{
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      content: Container(
        padding: EdgeInsets.all(10),
        child: Text(eroress),
      ),
    ),
    );
}