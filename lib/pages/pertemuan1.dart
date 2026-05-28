import 'package:flutter/material.dart';

class Pertemuan1Page extends StatelessWidget {
  const Pertemuan1Page({super.key});

  // Fungsi helper untuk membuat kartu materi (biar kode tidak berulang)
  Widget buildCard(String title, List<String> poinMateri) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18, 
                fontWeight: FontWeight.bold, 
                color: Colors.blueAccent
              ),
            ),
            const Divider(thickness: 1),
            const SizedBox(height: 8),
            // Mengubah list string menjadi deretan teks dengan simbol checklist
            ...poinMateri.map((poin) => Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_outline, size: 18, color: Colors.green),
                  const SizedBox(width: 8),
                  Expanded(child: Text(poin, style: const TextStyle(fontSize: 14))),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menambahkan AppBar agar user bisa kembali (Back) ke halaman list
      appBar: AppBar(
        title: const Text("Pertemuan 1"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header halaman
          const Center(
            child: Text(
              "Pengenalan Flutter & Android Studio",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Materi awal untuk memahami ekosistem pengembangan aplikasi mobile.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // Kartu Materi 1
          buildCard("Ekosistem Android Studio", [
            "Instalasi dan konfigurasi SDK",
            "Penggunaan Emulator untuk testing aplikasi",
            "Fitur Logcat untuk debugging kode",
          ]),

          // Kartu Materi 2
          buildCard("Dasar-Dasar Flutter", [
            "Struktur folder project Flutter",
            "Mengenal widget Stateless dan Stateful",
            "Fungsi Main dan Root Widget",
          ]),

          // Kartu Materi 3
          buildCard("Persiapan Project", [
            "Menjalankan 'Flutter Doctor'",
            "Memahami file pubspec.yaml",
            "Menjalankan aplikasi pertama kali",
          ]),
        ],
      ),
    );
  }
}