class Category{
  String urlImg;
  String name;
  List<Bahan> bahan;
  Category({required this.name, required this.urlImg,required this.bahan,});

}

class Bahan {
  String nama;
  num harga;
  String image;
  Bahan({required this.nama, required this.harga, required this.image });
  }