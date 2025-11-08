// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import 'dashboard_screen.dart'; // Import Dashboard

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? _errorMessage;

  // Fungsi untuk Validasi Sederhana (Kriteria 10%)
  void _doLogin() {
    setState(() {
      _errorMessage = null; // Reset pesan error
    });
    
    // Validasi sederhana: Login tidak boleh kosong [cite: 56]
    if (_usernameController.text.isEmpty || _passwordController.text.isEmpty) {
      setState(() {
        _errorMessage = "Username dan Password tidak boleh kosong!";
      });
      return;
    }

    // Jika berhasil, lakukan Navigasi ke Dashboard 
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardScreen(
        userName: "Aji", // Kirim data dummy ke Dashboard
      )),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const SizedBox(height: 80),
            // Text judul [cite: 23, 46]
            const Text(
              "Selamat Datang",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            // Text deskripsi [cite: 24, 46]
            const Text(
              "Aplikasi Mobile Lanjutan UPGRIS",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 40),
            // Gambar (Pakai Icon sebagai dummy jika tidak ada aset lokal) [cite: 25, 47]
            const Icon(Icons.devices_other, size: 100, color: Colors.blue), 
            const SizedBox(height: 40),

            // TextField: Email/Username dengan Icon [cite: 26, 28]
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                labelText: 'Username/Email',
                prefixIcon: Icon(Icons.person), // Icon di textfield [cite: 28, 48]
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // TextField: Password dengan Icon [cite: 26, 28]
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock), // Icon di textfield [cite: 28, 48]
                border: OutlineInputBorder(),
              ),
            ),
            
            // Tampilkan error jika ada
            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 10.0),
                child: Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),

            const SizedBox(height: 30),

            // Tombol Login [cite: 27]
            ElevatedButton(
              onPressed: _doLogin,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                'LOGIN',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}