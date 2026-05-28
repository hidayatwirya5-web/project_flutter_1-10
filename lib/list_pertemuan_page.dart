import 'package:flutter/material.dart';
// Pastikan path import ini sudah sesuai dengan struktur folder kamu
import 'pages/pertemuan1.dart';
import 'pages/pertemuan2.dart';
import 'pages/pertemuan3.dart';
import 'pages/pertemuan4.dart';
import 'pages/pertemuan5.dart';
import 'pages/pertemuan6.dart';
import 'pages/pertemuan7.dart';
import 'pages/pertemuan8.dart'; 
// import 'pages/pertemuan9.dart'; // Buka comment ini jika file pertemuan9.dart sudah ada
import 'pages/pertemuan10.dart';  // Tambahkan import Pertemuan 10 di sini

class ListPertemuanPage extends StatelessWidget {
  const ListPertemuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Data daftar pertemuan (Ditambahkan Pertemuan 9 & 10)
    final List<String> daftarPertemuan = [
      "Pengenalan Android",
      "Widget dan Button",
      "Activity & Intent",
      "Toast & AlertDialog",
      "ListView & E-Commerce",
      "Checkbox & Dashboard",
      "Radio Button & Detail",
      "Autocomplete & Spinner",
      "Materi Pertemuan 9", // Sesuaikan dengan judul materi ke-9 kamu jika ada
      "Tab Layout, ViewPager & Firebase Auth", // Judul Pertemuan 10
    ];

    // 2. Daftar halaman tujuan (Ditambahkan halaman tujuan 9 & 10)
    final List<Widget> halamanTujuan = [
      const Pertemuan1Page(),
      const Pertemuan2Page(),
      const Pertemuan3Page(),
      const Pertemuan4Page(),
      const Pertemuan5Page(),
      const Pertemuan6Page(),
      const Pertemuan7Page(),
      const Pertemuan8Page(),
      const Placeholder(), // Menggunakan Placeholder jika file Pertemuan 9 belum dibuat
      const Pertemuan10(), // Mengarah langsung ke Gerbang Pertemuan10 di folder lib/pages/
    ];

    return Scaffold(
      backgroundColor: Colors.grey[50], // Background yang lebih soft
      appBar: AppBar(
        title: const Text(
          "Daftar Materi",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Bagian Header Sederhana
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Selamat Belajar!",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Silahkan pilih materi pertemuan di bawah ini.",
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 10),

          // List Materi
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: daftarPertemuan.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "${index + 1}",
                        style: const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    title: Text(
                      "Pertemuan ${index + 1}",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue[700],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      daftarPertemuan[index],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => halamanTujuan[index],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
          
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text(
              "Copyright © 2026 - Mobile Programming Class",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}