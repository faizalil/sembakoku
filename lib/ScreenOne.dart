// ignore_for_file: prefer_const_constructors

import 'dart:math';
import 'dart:ui';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:ppp/Keranjang.dart';
import 'package:ppp/Model/Model_Category.dart';
import 'package:ppp/NavBar.dart';
// ignore: unused_import
import 'package:ppp/main.dart';

Future<void> main() async => runApp(NavBar());

class ScreenOne extends StatefulWidget {
  List<Bahan> selectedbahan;
  ScreenOne({
    super.key,
    this.selectedbahan = const [],
  });

  @override
  State<ScreenOne> createState() => _ScreenOneState();
}

class _ScreenOneState extends State<ScreenOne> {
  @override
  void initState() {
    super.initState();
    setState(() {
      for (var i = 0; i < widget.selectedbahan.length; i++) {
        totalHarga = widget.selectedbahan[i].harga + totalHarga;
      }
    });
  }

  int _value = 1;
  String dropdownvalue = 'Jawa Timur';
  var items = [
    'Gresik',
    'Sidoarjo',
    'Surabaya',
    'Jawa Timur',
  ];
  num totalHarga = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NavBar(),
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(118, 160, 70, 1),
        title: Text(
          'SembakoKu',
          style: TextStyle(color: Colors.white),
        ),
      ),
      backgroundColor: Color.fromRGBO(252, 249, 198, 1),
      body: ListView(
        padding: EdgeInsets.only(bottom: 45),
        children: [
          Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: const [
                  Image(
                    image: AssetImage('assets/images/Peta.jpeg'),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 310,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 47),
                    child: Container(
                      height: 142,
                      width: 360,
                      // ignore: sort_child_properties_last
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Keranjang',
                                style: TextStyle(
                                      fontSize: 13),
                                ),
                                Text(
                                  // Day,Month Date,Year
                                  DateFormat.yMMMd().format(DateTime.now()),
                                  style: TextStyle(
                                      fontSize: 13),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 2,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15),
                                  child: InkWell(
                                    child: Icon(Icons.shopping_cart, size: 38),
                                    onTap: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  Keranjang()));
                                    },
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 15),
                                  child: Icon(Icons.date_range, size: 35),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Text('LOCATION'),
                                Icon(
                                  Icons.location_on_rounded,
                                  size: 16,
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 40,
                                  width: 340,
                                  decoration: BoxDecoration(
                                    color: Color.fromRGBO(118, 160, 70, 1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      DropdownButton(
                                        value: dropdownvalue,
                                        icon: Icon(Icons.keyboard_arrow_down,
                                            color: Colors.black87),
                                        items: items.map(
                                          (String items) {
                                            return DropdownMenuItem(
                                              value: items,
                                              child: Text(
                                                items,
                                                style: TextStyle(fontSize: 20),
                                              ),
                                            );
                                          },
                                        ).toList(),
                                        onChanged: ((String? newValue) {
                                          setState(() {
                                            dropdownvalue = newValue!;
                                          });
                                        }),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: const [
                        Text('CATEGORY',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold))
                      ],
                    ),
                  ),
                  // SizedBox(
                  //   height: 10,
                  // ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Container(
                          width: 240,
                          height: 150,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/addbox1.jpg'),
                              colorFilter: ColorFilter.mode(
                                  Colors.black12.withOpacity(0.5),
                                  BlendMode.darken),
                            ),
                            borderRadius: BorderRadius.circular(35),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: const [
                              Text(
                                'Sayur',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 2),
                        InkWell(
                          child: Container(
                            width: 240,
                            height: 150,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                  image:
                                      AssetImage('assets/images/addbox2.jpg'),
                                  colorFilter: ColorFilter.mode(
                                      Colors.black.withOpacity(0.5),
                                      BlendMode.darken),
                                ),
                                borderRadius: BorderRadius.circular(35)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: const [
                                Text(
                                  'Daging',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Keranjang()));
                          },
                        ),
                        SizedBox(width: 2),
                        InkWell(
                          child: Container(
                            width: 240,
                            height: 150,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                  image:
                                      AssetImage('assets/images/addbox3.jpg'),
                                  colorFilter: ColorFilter.mode(
                                      Colors.black.withOpacity(0.5),
                                      BlendMode.darken),
                                ),
                                borderRadius: BorderRadius.circular(20)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: const [
                                Text(
                                  'Buah',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => Keranjang()));
                          },
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 50,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      children: [
                        Container(
                          height: 60,
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(118, 160, 70, 1),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Center(
                              child: Text(
                            'Keranjang Bahan',
                            style: TextStyle(fontSize: 20),
                          )),
                        ),
                        Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                              color: Color.fromRGBO(214, 205, 164, 1),
                              borderRadius: BorderRadius.circular(5)),
                          child: SafeArea(
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: widget.selectedbahan.length,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                  margin: EdgeInsets.only(bottom: 10),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Image.asset(
                                        widget.selectedbahan[index].image,
                                        fit: BoxFit.cover,
                                        width: 45,
                                      ),
                                      Text(widget.selectedbahan[index].nama),
                                      Text(
                                          ' Rp. ${widget.selectedbahan[index].harga.toString()}')
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        Container(
                            height: 40,
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(118, 160, 70, 1),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Center(
                              child: Text('Rp. ${totalHarga.toString()}'),
                            )),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        height: 30,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color.fromRGBO(118, 160, 70, 1)),
                          child: InkWell(
                            child: Text('Tambah Bahan'),
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => Keranjang(
                                            bahanTambahan: widget.selectedbahan,
                                          )));
                            },
                          ),
                        ),
                      ),
                      Container(
                        height: 30,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              widget.selectedbahan = [];
                              totalHarga = 0;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Color.fromRGBO(118, 160, 70, 1)),
                          child: Text('Hapus Bahan'),
                        ),
                      ),
                      // Container(
                      //   height: 30,
                      //   child: ElevatedButton(
                      //     onPressed: () {
                      //       setState(() {
                      //         for (var i = 0;
                      //             i < widget.selectedbahan.length;
                      //             i++) {
                      //           totalHarga =
                      //               widget.selectedbahan[i].harga + totalHarga;
                      //         }
                      //       });
                      //     },
                      //     style: ElevatedButton.styleFrom(
                      //         backgroundColor: Color.fromRGBO(118, 160, 70, 1)),
                      //     child: Text('Total Harga'),
                      //   ),
                      // )
                    ],
                  )
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
