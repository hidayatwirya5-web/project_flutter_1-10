import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

// 1. Tambahkan dua import wajib ini [cite: 189, 190]
import 'package:firebase_core/firebase_core.dart'; 
import 'firebase_options.dart'; 

import 'profile_page.dart'; 
import 'list_pertemuan_page.dart'; 

// 2. Ubah void main() menjadi async [cite: 193]
void main() async {
  // Memastikan binding Flutter engine sudah siap sebelum inisialisasi [cite: 194]
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inisialisasi Firebase sesuai opsi platform saat ini [cite: 195, 197]
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Jalankan aplikasi [cite: 198]
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UTS Mobile Programming',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // List halaman untuk menampung isi dari Bottom Navigation Bar
  final List<Widget> _pages = [
    const ListPertemuanPage(), // Halaman indeks 0 (Daftar Pertemuan)
    const ProfilePage(),       // Halaman indeks 1 (Profil Kamu)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("UTS - Sistem Informasi"),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        centerTitle: true,
      ),
      body: _pages[_currentIndex],
      
      // Implementasi Salomon Bottom Bar
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: [
          /// Item Menu untuk List Pertemuan
          SalomonBottomBarItem(
            icon: const Icon(Icons.list),
            title: const Text("List"),
            selectedColor: Colors.purple,
          ),

          /// Item Menu untuk Profile
          SalomonBottomBarItem(
            icon: const Icon(Icons.person),
            title: const Text("Profile"),
            selectedColor: Colors.teal,
          ),
        ],
      ),
    );
  }
}