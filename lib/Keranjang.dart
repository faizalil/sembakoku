// import 'package:flutter/material.dart';
// import 'package:ppp/NavBar.dart';
// // ignore: unused_import
// import 'package:ppp/main.dart';
// ignore_for_file: prefer_const_constructors

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:ppp/DetailKeranjang.dart';
import 'package:ppp/Keranjang2.dart';
import 'package:ppp/Model/Model_Category.dart';
import 'package:ppp/ScreenOne.dart';

class Keranjang extends StatelessWidget {

List<Bahan> keranjang = [

];
  List<Category> category = [
    Category(
      name: "Daging",
      urlImg: "assets/images/DAGING.png",
      bahan: [
        Bahan(
          nama: "Daging Ayam Boiler", 
          harga: 30442,
          image: "assets/images/DAGING.png",
        ),
        Bahan(
          nama: "Daging Sapi", 
          harga: 114781,
          image: "assets/images/DAGING.png",
          ),
        Bahan(
          nama: "Daging Ayam Kampung", 
          harga: 114781,
          image: "assets/images/DagingSapi.png",
          ),
      ],
    ),

    Category(
      name: "Sayur", 
      urlImg: "assets/images/Sayuran.png",
      bahan: [
        Bahan(
          nama: "Sayur Kangkung", 
          harga: 20000,
          image: "assets/images/Kangkung.png"
        ),
        Bahan(
          nama: "Sayur Bayam",
          harga: 20000,
          image: "assets/images/Sayur Bayam.png"
          ),
        Bahan(
          nama: "Kol/Kubis",
          harga: 9421,
          image: "assets/images/kol.png"
          ),
        Bahan(
          nama: "Tomat",
          harga: 7445, 
          image: "assets/images/Tomat.png"
          ),
        Bahan(
          nama: "Wortel",
          harga: 11200,
          image: "assets/images/Tomat.png"
          ),
        Bahan(
          nama: "Buncis",
          harga: 11000,
          image: "assets/images/Buncis.png"
          ),
        Bahan(
          nama: "kentang",
          harga: 20000,
          image: "assets/images/Kentang.png"
          ),
        Bahan(
          nama: "Terong",
          harga: 20000,
          image: "assets/images/Terong.png"
          ),
      ]
    ),
    Category(
      name: "Buah-buahan",
      urlImg: "assets/images/buah.png",
      bahan: [
        Bahan(
          nama: "Pisang",
          harga: 10000,
          image: "assets/images/Pisang.png",
          ),
        Bahan(
          nama:"Jagung",
          harga: 20000,
          image: "assets/images/Jagung.png",
            ),
        Bahan(
          nama:"UBI",
          harga: 20000,
          image: "assets/images/UBI.png",
            ),
        Bahan(
          nama:"Jeruk",
          harga: 20000,
          image: "assets/images/Jeruk.png",
            ),
      ]
      ),
      Category(
        name: "Sembako",
        urlImg: "assets/images/GulaPasir.png",
        bahan: [
          Bahan(
            nama: "Gula Pasir",
            harga: 13076,
            image:"assets/images/Sugar.png"
            ),
          Bahan(
            nama: "Gula Jawa",
            harga: 15000,
            image: "assets/images/GulaJawa.png"
            ),
          Bahan(
            nama: "Beras",
            harga: 10647,
            image: "assets/images/Beras.png"
            ),
          Bahan(
            nama: "Minyak Goreng",
            harga: 16179,
            image: "assets/images/MinyakBotol.png"
            ),
          Bahan(
            nama: "Susu",
            harga: 39576,
            image: "assets/images/SUSU.png"
            ),
          Bahan(
            nama: "Telur ayam",
            harga: 26808,
            image: "assets/images/Telur ayam.png"
            ),
          Bahan(
            nama: "Telur Bebek",
            harga: 42681,
            image: "assets/images/telur bebek.png"
            ),
        ]
        ),
  ];

  List<Bahan> bahanTambahan;
   Keranjang({super.key, this.bahanTambahan = const[]});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(118, 160, 70, 1),
        title: Center(
          child: Text(
            'Pilih Belanjaan Anda',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
            Center(
              child: Container(
                child: Center(child: Text('Pilih kategori Bahan',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                )),
                    height: 30,
                    width: 250,
                    decoration: const BoxDecoration(
                      color: Colors.black12,
                        borderRadius: BorderRadius.all(Radius.circular(10),
                        ),
                        ),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Container(
              height: MediaQuery.of(context).size.height * 0.8,
              child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, 
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,  
              ),
               physics: NeverScrollableScrollPhysics(),
               scrollDirection: Axis.vertical,
              itemCount: category.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context, 
                      MaterialPageRoute(
                        builder: (context) => DetailCategory(bahan: category[index].bahan, namaBahan: category[index].name, bahanTambahan: bahanTambahan,)));
                  },
                  child: Column(
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        child: Image.asset(category[index].urlImg, fit: BoxFit.cover,)
                        ),
                      Text(category[index].name),
                    ],
                    
                  ),
                  
                );
              },)
            )
        ],
      ),
    );
  }
}
