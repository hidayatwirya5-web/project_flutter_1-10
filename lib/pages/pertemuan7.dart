import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Pertemuan7Page(),
    debugShowCheckedModeBanner: false,
  ));
}

class Pertemuan7Page extends StatefulWidget {
  const Pertemuan7Page({super.key});

  @override
  State<Pertemuan7Page> createState() => _Pertemuan7PageState();
}

class _Pertemuan7PageState extends State<Pertemuan7Page> {
  final _namaController = TextEditingController();
  
  // State untuk berbagai jenis Radio Button
  String? _jenkel;       // RadioListTile (Vertical)
  String? _ukuranBaju;   // Radio Horizontal (Row)
  String? _statusMhs;    // Radio Toggleable
  String? _agama;        // Radio Dasar

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 7 - Full Radio Button"),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Nama Lengkap:", style: TextStyle(fontWeight: FontWeight.bold)),
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),

            // 1. RadioListTile (Vertical - Area tap luas)
            const Text("Jenis Kelamin (RadioListTile):", style: TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile(
              title: const Text("Laki-laki"),
              value: "Laki-laki",
              groupValue: _jenkel,
              onChanged: (val) => setState(() => _jenkel = val.toString()),
            ),
            RadioListTile(
              title: const Text("Perempuan"),
              value: "Perempuan",
              groupValue: _jenkel,
              onChanged: (val) => setState(() => _jenkel = val.toString()),
            ),
            const Divider(),

            // 2. Radio Horizontal (Menggunakan Row - Sesuai PPT)
            const Text("Ukuran Baju (Radio Horizontal):", style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                Radio(
                  value: "S",
                  groupValue: _ukuranBaju,
                  onChanged: (val) => setState(() => _ukuranBaju = val.toString()),
                ),
                const Text("S"),
                Radio(
                  value: "M",
                  groupValue: _ukuranBaju,
                  onChanged: (val) => setState(() => _ukuranBaju = val.toString()),
                ),
                const Text("M"),
                Radio(
                  value: "L",
                  groupValue: _ukuranBaju,
                  onChanged: (val) => setState(() => _ukuranBaju = val.toString()),
                ),
                const Text("L"),
              ],
            ),
            const Divider(),

            // 3. Radio Toggleable (Bisa di-unselect - Sesuai PPT)
            const Text("Status Mahasiswa (Toggleable):", style: TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile(
              title: const Text("Aktif"),
              subtitle: const Text("Klik lagi untuk batal pilih"),
              value: "Aktif",
              toggleable: true, // Fitur Toggleable
              groupValue: _statusMhs,
              onChanged: (val) => setState(() => _statusMhs = val?.toString()),
            ),
            const Divider(),

            // 4. Radio Dasar (Vertical Dasar)
            const Text("Agama:", style: TextStyle(fontWeight: FontWeight.bold)),
            Column(
              children: [
                Row(children: [
                  Radio(value: "Islam", groupValue: _agama, onChanged: (val) => setState(() => _agama = val.toString())),
                  const Text("Islam")
                ]),
                Row(children: [
                  Radio(value: "Kristen", groupValue: _agama, onChanged: (val) => setState(() => _agama = val.toString())),
                  const Text("Kristen")
                ]),
              ],
            ),

            const SizedBox(height: 30),

            // Tombol Tampilkan Data ke Halaman Detail
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailPertemuan7(
                        nama: _namaController.text,
                        jenkel: _jenkel ?? "-",
                        ukuran: _ukuranBaju ?? "-",
                        status: _statusMhs ?? "Belum memilih",
                        agama: _agama ?? "-",
                      ),
                    ),
                  );
                },
                child: const Text("TAMPILKAN DATA", style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 20),
            const Center(child: Text("")),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// HALAMAN DETAIL (LATIHAN PPT)
// ==========================================
class DetailPertemuan7 extends StatelessWidget {
  final String nama, jenkel, ukuran, status, agama;

  const DetailPertemuan7({
    super.key,
    required this.nama,
    required this.jenkel,
    required this.ukuran,
    required this.status,
    required this.agama,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hasil Output")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("DATA MAHASISWA", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Divider(),
            Text("Nama: $nama"),
            Text("Jenis Kelamin: $jenkel"),
            Text("Ukuran Baju: $ukuran"),
            Text("Status: $status"),
            Text("Agama: $agama"),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Kembali"),
            ),
          ],
        ),
      ),
    );
  }
}