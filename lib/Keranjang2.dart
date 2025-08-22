import 'dart:io';

import 'package:flutter/material.dart';
import 'package:ppp/ScreenOne.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/rendering.dart';

class Keranjang2 extends StatefulWidget {
  const Keranjang2({super.key});

  @override
  State<Keranjang2> createState() {
    return _Keranjang2State();
  }
}

class _Keranjang2State extends State<Keranjang2> {
  bool _value = false;
  int val = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color.fromRGBO(118, 160, 70, 1),
          title: Text('Pilih Belanjaan Anda')),
      body: Column(
        children: <Widget>[
          SizedBox(
            height: 35,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                child: Center(child: Text('DAGING')),
                height: 35,
                width: 150,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(10),
                ),
              )
            ],
          ),
          SizedBox(
            height: 30,
          ),
          Column(
            children:[
              Padding(
                padding: const EdgeInsets.all(15),
                child: InkWell(
                    child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Image.asset('assets/images/DAGING.png',
                        width: 50, height: 50),
                    Column(
                      children: [
                        Text('Daging Ayam',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                        Text('Rp.20.0000')
                      ],
                    ),
                    Row(
                      children: [
                        Checkbox(
                            value: false,
                            onChanged: (value) {
                              setState(() {
                                _value = value!;
                              });
                            },
                          ),
                      ],
                    )
                  ],
                )),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Image.asset(
                        'assets/images/Sayuran.png',
                        width: 50,
                        height: 50,
                      ),
                      Column(
                        children: [
                          Text(
                            'Sayuran',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('Rp.20.0000')
                        ],
                      ),
                      Row(
                        children: [
                          Checkbox(
                            value: false,
                            onChanged: (value) {
                              setState(() {
                                _value = value!;
                              });
                            },
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
          Flexible(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [TextButton(onPressed: (() {}), child: Text('tambah'))],
            ),
          ),
        ],
      ),
    );
  }
}
