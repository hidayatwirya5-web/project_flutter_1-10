import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Pertemuan5Page(),
    debugShowCheckedModeBanner: false,
  ));
}

// 1. Model Data Produk
class Produk {
  final String nama;
  final int harga;
  bool isSelected; // Untuk keperluan checkout

  Produk({required this.nama, required this.harga, this.isSelected = false});
}

class Pertemuan5Page extends StatefulWidget {
  const Pertemuan5Page({super.key});

  @override
  State<Pertemuan5Page> createState() => _Pertemuan5PageState();
}

class _Pertemuan5PageState extends State<Pertemuan5Page> {
  // Daftar Produk yang tersedia di toko
  final List<Produk> _daftarProduk = [
    Produk(nama: "Laptop Gaming", harga: 15000000),
    Produk(nama: "Mouse Wireless", harga: 300000),
    Produk(nama: "Keyboard Mechanical", harga: 800000),
    Produk(nama: "Monitor 24 Inch", harga: 2000000),
    Produk(nama: "Headset RGB", harga: 500000),
  ];

  // List untuk menampung barang di keranjang
  final List<Produk> _keranjang = [];

  // Fungsi Tambah ke Keranjang
  void _tambahKeKeranjang(Produk produk) {
    setState(() {
      _keranjang.add(produk);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${produk.nama} ditambah ke keranjang"), duration: const Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 5 - Toko Online"),
        backgroundColor: Colors.blueAccent,
        actions: [
          // ICON KERANJANG DENGAN BADGE MERAH
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  // Navigasi ke Halaman Checkout
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CheckoutPage(keranjang: _keranjang),
                    ),
                  ).then((value) => setState(() {})); // Refresh saat kembali
                },
              ),
              if (_keranjang.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      '${_keranjang.length}',
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _daftarProduk.length,
        itemBuilder: (context, index) {
          final item = _daftarProduk[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.inventory_2, color: Colors.blue),
              title: Text(item.nama, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("Rp ${item.harga}"),
              trailing: ElevatedButton(
                onPressed: () => _tambahKeKeranjang(item),
                child: const Text("Tambah"),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ==========================================
// HALAMAN CHECKOUT (Daftar barang di keranjang)
// ==========================================
class CheckoutPage extends StatefulWidget {
  final List<Produk> keranjang;
  const CheckoutPage({super.key, required this.keranjang});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang & Checkout"),
        backgroundColor: Colors.orange,
      ),
      body: widget.keranjang.isEmpty
          ? const Center(child: Text("Keranjang masih kosong!"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.keranjang.length,
                    itemBuilder: (context, index) {
                      final item = widget.keranjang[index];
                      return CheckboxListTile(
                        title: Text(item.nama),
                        subtitle: Text("Rp ${item.harga}"),
                        value: item.isSelected,
                        onChanged: (bool? value) {
                          setState(() {
                            item.isSelected = value!;
                          });
                        },
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      onPressed: () {
                        // Logika Checkout (Hanya yang dicentang)
                        int total = 0;
                        int jumlahTercentang = 0;
                        for (var item in widget.keranjang) {
                          if (item.isSelected) {
                            total += item.harga;
                            jumlahTercentang++;
                          }
                        }

                        if (jumlahTercentang > 0) {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Konfirmasi Checkout"),
                              content: Text("Total belanja untuk $jumlahTercentang barang adalah:\nRp $total"),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    // Hapus item yang sudah dicheckout dari keranjang asli
                                    widget.keranjang.removeWhere((element) => element.isSelected);
                                    Navigator.pop(context); // Tutup dialog
                                    Navigator.pop(context); // Kembali ke toko
                                  },
                                  child: const Text("PROSES BAYAR"),
                                )
                              ],
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Pilih minimal 1 barang!")),
                          );
                        }
                      },
                      child: const Text("CHECKOUT SEKARANG", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}