import 'package:flutter/material.dart';

class Product {
  String nama;
  Product(this.nama); 
}

class Keranjang extends ChangeNotifier {
  List<Product> _items = [];

  List<Product> get items => _items;

  // GANTI INI → dari "n" menjadi "jumlah"
  int get jumlah => _items.length;

  // Tambah item
  void add(Product p) {
    _items.add(p);
    notifyListeners();
  }

  // Hapus item (BIAR HALAMAN KERANJANG JALAN)
  void remove(Product p) {
    _items.remove(p);
    notifyListeners();
  }
}
