// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/login_screen.dart'; // Import halaman Login

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Advance Mobile App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // BARIS INI DITAMBAHKAN/DIUBAH UNTUK MENGHILANGKAN DEBUG BANNER
      debugShowCheckedModeBanner: false, 
      
      // Halaman pertama adalah Login
      home: LoginScreen(), 
    );
  }
}