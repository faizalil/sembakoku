import 'package:flutter/material.dart';

class InputWidget extends StatelessWidget {
  late String title;
  late bool isHide;
  late TextEditingController controler;
  InputWidget({super.key, required this.title, required this.isHide, required this.controler});

  @override 
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.only(left: 4),
          child:  Align(
            alignment: Alignment.centerLeft,
            child: Text(title,
            style: const TextStyle(color: Colors.black,
            fontSize: 18
            ),
            )),
        ),
        const SizedBox(height: 5,),
        Container(
          height: 40,
          decoration: const BoxDecoration(
            color: Color.fromRGBO(217, 217, 217, 0.6),
            borderRadius: BorderRadius.all(Radius.circular(10), 
            ),
          ),
          child:  Padding(
            padding:const EdgeInsets.all(8),
            child: TextFormField(
              controller: controler,
              obscureText: isHide,
              decoration:const InputDecoration(border: InputBorder.none,),
            ),
          ),
        ),
      ],
    );
  }
}