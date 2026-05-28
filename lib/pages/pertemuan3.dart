import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Pertemuan3Page(),
    debugShowCheckedModeBanner: false,
  ));
}

// ==========================================
// HALAMAN INPUT (Sesuai ProdukForm di Word)
// ==========================================
class Pertemuan3Page extends StatefulWidget {
  const Pertemuan3Page({super.key});

  @override
  State<Pertemuan3Page> createState() => _Pertemuan3PageState();
}

class _Pertemuan3PageState extends State<Pertemuan3Page> {
  // Attribute TextEditingController (Sesuai Image 14 & 15 di Word)
  final _kodeProdukController = TextEditingController();
  final _namaProdukController = TextEditingController();
  final _hargaProdukController = TextEditingController();

  // Implementasi Fungsi/Method Widget (Sesuai Image 11 di Word)
  Widget _textboxKodeProduk() {
    return TextField(
      decoration: const InputDecoration(labelText: "Kode Produk"),
      controller: _kodeProdukController,
    );
  }

  Widget _textboxNamaProduk() {
    return TextField(
      decoration: const InputDecoration(labelText: "Nama Produk"),
      controller: _namaProdukController,
    );
  }

  Widget _textboxHargaProduk() {
    return TextField(
      decoration: const InputDecoration(labelText: "Harga"),
      controller: _hargaProdukController,
    );
  }

  Widget _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        // Mengirim data ke ProdukDetail (Sesuai Image 16 di Word)
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeProduk: _kodeProdukController.text,
              namaProduk: _namaProdukController.text,
              harga: int.parse(_hargaProdukController.text),
            ),
          ),
        );
      },
      child: const Text("Simpan"),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form Produk")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _textboxKodeProduk(),
            _textboxNamaProduk(),
            _textboxHargaProduk(),
            const SizedBox(height: 20),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// HALAMAN OUTPUT (Sesuai ProdukDetail di Word)
// ==========================================
class ProdukDetail extends StatelessWidget {
  final String? kodeProduk;
  final String? namaProduk;
  final int? harga;

  // Constructor untuk menerima data (Sesuai Image 12 di Word)
  const ProdukDetail({
    super.key,
    this.kodeProduk,
    this.namaProduk,
    this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Produk")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Kode Produk : $kodeProduk"),
            Text("Nama Produk : $namaProduk"),
            Text("Harga : $harga"),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}