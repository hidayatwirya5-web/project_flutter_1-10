import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

void main() {
  runApp(const MaterialApp(
    home: Pertemuan4Page(),
    debugShowCheckedModeBanner: false,
  ));
}

class Pertemuan4Page extends StatefulWidget {
  const Pertemuan4Page({super.key});

  @override
  State<Pertemuan4Page> createState() => _Pertemuan4PageState();
}

class _Pertemuan4PageState extends State<Pertemuan4Page> {
  // Controller untuk menghapus/reset text
  final _namaController = TextEditingController();
  final _nimController = TextEditingController();

  // 1. Fungsi Simpan (Menampilkan Data di Pop-up Center/AlertDialog)
  void _simpanData() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Data Tersimpan"),
        content: Text("NIM: ${_nimController.text}\nNama: ${_namaController.text}"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  // 2. Fungsi Hapus (Reset Input)
  void _hapusData() {
    setState(() {
      _namaController.clear();
      _nimController.clear();
    });
    Fluttertoast.showToast(msg: "Data telah direset");
  }

  // 3. Fungsi ShowAlertDialog (Notifikasi Alert Sederhana)
  void _showSimpleAlert() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Row(
          children: [
            Icon(Icons.warning, color: Colors.orange),
            SizedBox(width: 10),
            Text("Notifikasi Alert"),
          ],
        ),
        content: const Text("Ini adalah contoh tampilan Alert Dialog."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("TUTUP"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 4 - Form Action"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nimController,
              decoration: const InputDecoration(labelText: "Masukkan NIM"),
            ),
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(labelText: "Masukkan Nama"),
            ),
            const SizedBox(height: 30),
            
            // Baris Tombol Aksi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _simpanData,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text("Simpan", style: TextStyle(color: Colors.white)),
                ),
                ElevatedButton(
                  onPressed: _hapusData,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text("Hapus", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // Tombol Khusus Alert Dialog
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _showSimpleAlert,
                child: const Text("Show Alert Dialog"),
              ),
            ),
            
            const Spacer(),
            const Text("Masih Inget?", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}