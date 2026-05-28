import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Pertemuan6Page(),
    debugShowCheckedModeBanner: false,
  ));
}

// ==========================================
// HALAMAN UTAMA (FORM CHECKBOX - MATERI)
// ==========================================
class Pertemuan6Page extends StatefulWidget {
  const Pertemuan6Page({super.key});

  @override
  State<Pertemuan6Page> createState() => _Pertemuan6PageState();
}

class _Pertemuan6PageState extends State<Pertemuan6Page> {
  // State untuk Checkbox (Materi PPT)
  bool _isCheckedDasar = false;
  bool _isSetujuTile = false;
  bool? _isTristate = null; // Untuk Tri-State Checkbox

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 6 - CheckBox"),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("1. CheckBox Dasar", style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                Checkbox(
                  value: _isCheckedDasar,
                  onChanged: (val) {
                    setState(() => _isCheckedDasar = val!);
                  },
                ),
                Text(_isCheckedDasar ? "Status: Checked" : "Status: Unchecked"),
              ],
            ),
            const Divider(),

            const Text("2. CheckboxListTile", style: TextStyle(fontWeight: FontWeight.bold)),
            CheckboxListTile(
              title: const Text("Setuju Syarat & Ketentuan"),
              subtitle: const Text("Klik untuk menyetujui koding Flutter"),
              secondary: const Icon(Icons.rule),
              value: _isSetujuTile,
              onChanged: (val) {
                setState(() => _isSetujuTile = val!);
              },
            ),
            const Divider(),

            const Text("3. Tri-State Checkbox", style: TextStyle(fontWeight: FontWeight.bold)),
            CheckboxListTile(
              title: const Text("Opsi Tri-State"),
              subtitle: const Text("Bisa true, false, atau null"),
              tristate: true,
              value: _isTristate,
              onChanged: (val) {
                setState(() => _isTristate = val);
              },
            ),

            const SizedBox(height: 40),

            // TOMBOL MENU LATIHAN (Dashboard & Profil)
            const Text("LATIHAN HALAMAN:", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const DashboardPage()));
                    },
                    icon: const Icon(Icons.dashboard),
                    label: const Text("Dashboard"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfilePage()));
                    },
                    icon: const Icon(Icons.person),
                    label: const Text("Profil"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// HALAMAN LATIHAN: DASHBOARD
// ==========================================
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        children: [
          _buildMenu(Icons.home, "Beranda", Colors.blue),
          _buildMenu(Icons.notifications, "Notifikasi", Colors.orange),
          _buildMenu(Icons.settings, "Pengaturan", Colors.green),
          _buildMenu(Icons.info, "Tentang", Colors.purple),
        ],
      ),
    );
  }

  Widget _buildMenu(IconData icon, String title, Color color) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ==========================================
// HALAMAN LATIHAN: PROFIL
// ==========================================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profil Saya")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            const SizedBox(height: 20),
            const Text("Mata Kuliah Mobile Programming", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Kembali ke Form"),
            )
          ],
        ),
      ),
    );
  }
}