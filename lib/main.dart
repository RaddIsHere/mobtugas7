import 'package:flutter/material.dart';
import 'package:p7/model/product.dart';
import 'package:p7/screen/halaman_keranjang.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Keranjang(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "GARAGE 88",
      debugShowCheckedModeBanner: false,
      home: HalamanBelanja(),
    );
  }
}

class HalamanBelanja extends StatelessWidget {
  const HalamanBelanja({super.key});

  @override
  Widget build(BuildContext context) {
    // Data product
    List<Product> produk = [
      Product('velg'),
      Product('spion'),
      Product('cvt'),
      Product('rem'),
      Product('roller'),
      Product('ring'),
      Product('lampu lazy'),
      Product('biled'),
      Product('knalpot'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Belanja"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 216, 147, 29),
        foregroundColor: Colors.white,

        actions: [
          // Icon keranjang + badge angka
          Stack(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HalamanKeranjang(),
                    ),
                  );
                },
                icon: Icon(Icons.shopping_cart),
              ),

              // Badge (angka)
              Positioned(
                right: 6,
                top: 6,
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Consumer<Keranjang>(
                    builder: (context, keranjang, child) {
                      return Text(
                        '${keranjang.jumlah}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: produk.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            elevation: 3,
            child: ListTile(
              title: Text(produk[index].nama),

              trailing: IconButton(
                icon: Icon(Icons.shopping_cart_checkout),

                onPressed: () {
                  Provider.of<Keranjang>(context, listen: false)
                      .add(produk[index]);

                  // Notifikasi popup
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content:
                          Text("${produk[index].nama} ditambahkan ke keranjang"),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
