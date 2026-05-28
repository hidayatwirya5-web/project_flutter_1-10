import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Pertemuan2Page(),
    debugShowCheckedModeBanner: false,
  ));
}

class Pertemuan2Page extends StatelessWidget {
  const Pertemuan2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 2 - Column & Row"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- CONTOH WIDGET COLUMN (Sesuai Image 5 & 6) ---
            const Text(
              "Contoh Widget Column:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Item 1 - Baris Pertama"),
                Text("Item 2 - Baris Kedua"),
                Text("Item 3 - Baris Ketiga"),
              ],
            ),

            const SizedBox(height: 30),
            const Divider(thickness: 2),
            const SizedBox(height: 20),

            // --- CONTOH WIDGET ROW (Sesuai Image 7 & 8) ---
            const Text(
              "Contoh Widget Row:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  color: Colors.red,
                  padding: const EdgeInsets.all(10),
                  child: const Text("Kotak 1", style: TextStyle(color: Colors.white)),
                ),
                Container(
                  color: Colors.green,
                  padding: const EdgeInsets.all(10),
                  child: const Text("Kotak 2", style: TextStyle(color: Colors.white)),
                ),
                Container(
                  color: Colors.blue,
                  padding: const EdgeInsets.all(10),
                  child: const Text("Kotak 3", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),

            const Spacer(),
            const Center(
              child: Text(
                "Masih Inget?",
                style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
    );
  }
}