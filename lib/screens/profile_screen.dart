// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Halaman Profil"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            // Foto / avatar [cite: 40, 47]
            const CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage('https://scontent-cgk2-2.cdninstagram.com/v/t51.2885-19/572203568_18243858094295705_2065525155579778467_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby4xMDgwLmMyIn0&_nc_ht=scontent-cgk2-2.cdninstagram.com&_nc_cat=105&_nc_oc=Q6cZ2QG3JKZu6QH_UKR7_TAVeuuYGGsnmij3ZZ1OKibgfL6zM39K0qBDH4P4SGUaZb2SQ34&_nc_ohc=eN8gcCO572IQ7kNvwE2iuT1&_nc_gid=Mh3UCLQBSXozM_geGQmpUQ&edm=AOQ1c0wBAAAA&ccb=7-5&oh=00_AfgSkoAd69iPd-z7T_Jt2AHuhnJB4iZrRKlKwpK-H15JXw&oe=691476DB&_nc_sid=8b3546'), // Gambar dummy
              backgroundColor: Colors.blueGrey,
            ),
            const SizedBox(height: 20),

            // Tampilkan data dalam Column [cite: 42, 49]
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // Text nama [cite: 41, 46]
                const Text("Nama: Ervianto Setya Aji Pamungkas", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                // Text NIM/ID [cite: 41, 46]
                const Text("NIM/ID: 23670137", style: TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                // Text email [cite: 41, 46]
                const Text("Email:eriviantosetyajipamungkas@gmail.com", style: TextStyle(fontSize: 18)),
              ],
            ),
            const SizedBox(height: 30),

            // Row kecil untuk info lain (Prodi - Semester) [cite: 43, 49]
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row( 
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Icon(Icons.school, size: 20, color: Colors.blue), // Icon [cite: 48]
                  SizedBox(width: 8),
                  Text("Prodi: Informatika", style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(width: 15),
                  Text("|"),
                  SizedBox(width: 15),
                  Text("Semester: 5E"),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Tombol Kembali ke Dashboard [cite: 44]
            ElevatedButton.icon(
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali ke Dashboard'),
              onPressed: () {
                // Gunakan Navigator.pop untuk kembali ke halaman sebelumnya [cite: 44, 50]
                Navigator.pop(context); 
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}