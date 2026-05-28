import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:email_validator/email_validator.dart';
import 'package:fluttertoast/fluttertoast.dart';

// =========================================================================
// 1. GERBANG UTAMA: MEMERIKSA STATUS LOGIN (PENGGANTI AUTH_PAGE)
// =========================================================================
class Pertemuan10 extends StatelessWidget {
  const Pertemuan10({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // Jika snapshot memiliki data, artinya user sudah login
          if (snapshot.hasData) {
            return const Pertemuan10MainScreen();
          }
          // Jika tidak ada data, artinya user belum login, arahkan ke Form Auth
          return const Pertemuan10AuthForm();
        },
      ),
    );
  }
}

// =========================================================================
// 2. TAMPILAN FORM LOGIN & REGISTER (GABUNGAN)
// =========================================================================
class Pertemuan10AuthForm extends StatefulWidget {
  const Pertemuan10AuthForm({super.key});

  @override
  State<Pertemuan10AuthForm> createState() => _Pertemuan10AuthFormState();
}

class _Pertemuan10AuthFormState extends State<Pertemuan10AuthForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  
  bool isLogin = true; // True = Login, False = Register
  bool isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Fungsi Logika Firebase Auth (Sign In / Sign Up)
  Future<void> _submitAuth() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);
    try {
      if (isLogin) {
        // Logika Sign In
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
        Fluttertoast.showToast(msg: "Login Berhasil!");
      } else {
        // Logika Sign Up
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
        Fluttertoast.showToast(msg: "Registrasi Berhasil! Otomatis Login.");
      }
    } on FirebaseAuthException catch (e) {
      Fluttertoast.showToast(
        msg: e.message ?? "Terjadi kesalahan",
        toastLength: Toast.LENGTH_LONG,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                isLogin ? Icons.lock_outline : Icons.person_add_outlined,
                size: 80,
                color: Colors.blue,
              ),
              const SizedBox(height: 16),
              Text(
                isLogin ? "Selamat Datang" : "Buat Akun Baru",
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              
              // Input Email dengan EmailValidator sesuai contoh materi
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) => value != null && !EmailValidator.validate(value)
                    ? "Masukkan email yang valid!"
                    : null,
              ),
              const SizedBox(height: 16),
              
              // Input Password
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
                validator: (value) => value != null && value.length < 6
                    ? "Password minimal 6 karakter!"
                    : null,
              ),
              const SizedBox(height: 16),

              // Muncul secara kondisional hanya saat mode REGISTER (!isLogin)
              if (!isLogin) ...[
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: true, 
                  // SILAKAN UBAH MENJADI SEPERTI INI (BENAR):
                  decoration: const InputDecoration(
                  labelText: "Confirm Password",
                  hintText: "Masukkan ulang password kamu", // <-- Diubah menjadi hintText
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock_outline),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Confirm password tidak boleh kosong';
                    }
                    if (value != _passwordController.text) {
                      return 'Password tidak sama dengan confirm password';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16), 
              ],
              
              const SizedBox(height: 8),

              // Tombol Submit
              ElevatedButton(
                onPressed: isLoading ? null : _submitAuth,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : Text(isLogin ? "LOGIN" : "DAFTAR AKUN"),
              ),
              const SizedBox(height: 16),
              
              // Tombol Pindah Mode (Login <-> Register)
              TextButton(
                onPressed: () {
                  setState(() {
                    isLogin = !isLogin;
                    _formKey.currentState?.reset();
                    // Mengosongkan teks input agar kembali bersih saat pindah halaman
                    _emailController.clear();
                    _passwordController.clear();
                    _confirmPasswordController.clear();
                  });
                },
                child: Text(isLogin
                    ? "Belum punya akun? Daftar di sini"
                    : "Sudah punya akun? Login di sini"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================================================================
// 3. HALAMAN UTAMA SETELAH LOGIN (TABLAYOUT & VIEWPAGER SESUAI PPT)
// =========================================================================
class Pertemuan10MainScreen extends StatefulWidget {
  const Pertemuan10MainScreen({super.key});

  @override
  State<Pertemuan10MainScreen> createState() => _Pertemuan10MainScreenState();
}

class _Pertemuan10MainScreenState extends State<Pertemuan10MainScreen> {
  final user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Pertemuan 10 - Dashboard"),
          backgroundColor: Colors.blue.shade300,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.black54,
            tabs: [
              Tab(icon: Icon(Icons.home), text: "Home"),
              Tab(icon: Icon(Icons.view_day), text: "ViewPager"),
              Tab(icon: Icon(Icons.person), text: "Profile"),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                Fluttertoast.showToast(msg: "Berhasil Logout");
              },
              icon: const Icon(Icons.logout),
            )
          ],
        ),
        body: TabBarView(
          children: [
            _buildHomeTab(),
            _buildViewPagerTab(),
            _buildProfileTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Materi Pertemuan 10",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Text(
              "Fokus utama pertemuan ini adalah penggunaan TabLayout (TabBar) untuk navigasi "
              "dan ViewPage (PageView) untuk konten yang bisa digeser (swipe)."),
          const Divider(height: 30),
          const Text(
            "Firebase Authentication",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Text(
              "Firebase memudahkan developer dalam mengelola login, registrasi, "
              "dan database secara realtime tanpa membangun server backend sendiri."),
        ],
      ),
    );
  }

  Widget _buildViewPagerTab() {
    return PageView(
      children: [
        Container(
          color: Colors.red.shade100,
          child: const Center(
            child: Text("Halaman Slide 1\n(Geser ke kiri)", 
                textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
        ),
        Container(
          color: Colors.green.shade100,
          child: const Center(
            child: Text("Halaman Slide 2\n(Geser lagi)", 
                textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
        ),
        Container(
          color: Colors.blue.shade100,
          child: const Center(
            child: Text("Halaman Slide 3\n(Selesai)", 
                textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.blue.shade100,
            child: const Icon(Icons.person, size: 50, color: Colors.blue),
          ),
          const SizedBox(height: 20),
          Text(
            "Selamat Datang,",
            style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
          ),
          Text(
            user?.email ?? "User Tidak Dikenal",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey),
          ),
          const SizedBox(height: 20),
          const Card(
            margin: EdgeInsets.symmetric(horizontal: 24),
            child: ListTile(
              leading: Icon(Icons.check_circle, color: Colors.green),
              title: Text("Status Autentikasi"),
              subtitle: Text("Terverifikasi Berhasil Login via Firebase"),
            ),
          )
        ],
      ),
    );
  }
}