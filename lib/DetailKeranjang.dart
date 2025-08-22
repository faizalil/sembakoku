// ignore_for_file: prefer_const_constructors, iterable_contains_unrelated_type

import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:ppp/Keranjang.dart';
import 'package:ppp/Model/Model_Category.dart';
import 'package:ppp/ScreenOne.dart';

class DetailCategory extends StatefulWidget {
  String namaBahan;
  List<Bahan> bahan = [];
  List<Bahan> bahanTambahan;
  DetailCategory({super.key, required this.bahan, required this.namaBahan, this.bahanTambahan = const[]});
  @override
  State<DetailCategory> createState() => _DetailKeranjangState();
}

class _DetailKeranjangState extends State<DetailCategory> {
  bool _value = false;
  // int val = -1;
  List<Bahan> selectedBahan = [];
  // var _isChecked;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(118, 160, 70, 1),
        title: Text("Daftar ${widget.namaBahan}"),
      ),
      body: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.8,
            child: ListView.builder(
              padding: EdgeInsets.all(20),
              itemCount: widget.bahan.length,
              itemBuilder: (context, index) {
                return Container(
                  child: CheckboxListTile(
                    value: selectedBahan.contains(widget.bahan[index]),
                    selectedTileColor: Colors.pink,
                    onChanged: (bool? value) {
                      setState(() {
                        if (value!) {
                          selectedBahan.add(widget.bahan[index]);
                          value = !value!;
                        }
                        
                      });
                    },
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(widget.bahan[index].image, fit: BoxFit.cover, width: 40,),
                        Flexible(child: Text(widget.bahan[index].nama, overflow: TextOverflow.ellipsis,)),
                        Text('Rp. ${widget.bahan[index].harga.toString()}'),

                      ],
                    ),
                    ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                height: 35,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(118, 160, 70, 1),
                  borderRadius: BorderRadius.circular(5)),
                child: InkWell(         
                  child: Center(child: Text("Tambahkan")),
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => ScreenOne(selectedbahan: selectedBahan + widget.bahanTambahan,)));
                  },
                ),
              ),
              Container(
                height: 35,
                decoration: BoxDecoration(
                  color: Color.fromRGBO(118, 160, 70, 1),
                  borderRadius: BorderRadius.circular(5)),
                child: InkWell(         
                  child: Center(child: Text("Pilih Bahan Lainnya")),
                  onTap: () {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context) => Keranjang(bahanTambahan: selectedBahan + widget.bahanTambahan,)));
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
