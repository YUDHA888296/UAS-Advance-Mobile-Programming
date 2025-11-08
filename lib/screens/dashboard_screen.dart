// lib/screens/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'profile_screen.dart'; // Import Halaman Profil

// Widget untuk item menu (untuk kerapian kode/widget separation)
class MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  // Ubah tipe data onTap menjadi nullable dengan '?'
  // Agar bisa menerima null (walaupun kita akan menggunakan fungsi kosong)
  final VoidCallback? onTap; 

  const MenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Tiap item menu pakai Icon + Text
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 40, color: Colors.blue), // Icon
          const SizedBox(height: 8),
          Text(title), // Text
        ],
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  final String userName;
  const DashboardScreen({super.key, required this.userName});

  void _goToProfile(BuildContext context) {
    // Saat klik menu Profil pindah ke Halaman Profil (pakai Navigator)
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProfileScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar berisi judul aplikasi dan icon notifikasi
      appBar: AppBar(
        title: const Text("AMP App Dashboard"),
        actions: const <Widget>[
          IconButton(
            icon: Icon(Icons.notifications), // Icon notifikasi
            onPressed: null, // Biarkan kosong/null untuk tampilan
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Bagian header berisi text nama user
              Text("Halo, $userName",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              // Gambar/banner di atas
              Container(
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.lightBlue.shade100,
                  borderRadius: BorderRadius.circular(10),
                  image: const DecorationImage(
                    image: NetworkImage("https://kuliahkaryawansabtuminggu.com/wp-content/uploads/2019/12/GEDUNG-7-777x437.jpg"), // Gambar dummy
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              
              const Text("Menu Utama", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),

              // Tampilkan menu dalam bentuk Row minimal 3 item
              Row( 
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  // Menu 1: Profil (icon person)
                  MenuItem(
                    icon: Icons.person,
                    title: "Profil",
                    onTap: () => _goToProfile(context), // Navigasi ke Profil
                  ),
                  // Menu 2: Data (icon list)
                  MenuItem( // Hapus 'const' karena kita tidak menggunakan const untuk onTap
                    icon: Icons.list_alt,
                    title: "Data",
                    onTap: () {}, // <--- PERBAIKAN: Mengganti 'null' dengan fungsi kosong
                  ),
                  // Menu 3: Pengaturan (icon settings)
                  MenuItem( // Hapus 'const' karena kita tidak menggunakan const untuk onTap
                    icon: Icons.settings,
                    title: "Pengaturan",
                    onTap: () {}, // <--- PERBAIKAN: Mengganti 'null' dengan fungsi kosong
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}