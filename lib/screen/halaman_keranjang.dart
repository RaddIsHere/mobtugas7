import 'package:flutter/material.dart';
import 'package:p7/model/product.dart';
import 'package:provider/provider.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Keranjang"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 216, 147, 29),
        foregroundColor: Colors.white,
      ),

      body: Consumer<Keranjang>(
        builder: (context, value, child) {

          // Jika keranjang kosong
          if (value.items.isEmpty) {
            return Center(
              child: Text(
                "Keranjang masih kosong",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          // Jika ada item dalam keranjang
          return ListView.builder(
            itemCount: value.items.length,
            itemBuilder: (context, index) {
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                elevation: 3,
                child: ListTile(
                  title: Text(value.items[index].nama),

                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {

                      final namaItem = value.items[index].nama;

                      value.remove(value.items[index]);

                      // Notifikasi item dihapus
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("$namaItem dihapus dari keranjang"),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
