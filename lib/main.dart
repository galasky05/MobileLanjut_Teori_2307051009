import 'package:flutter/material.dart';
// Import halaman login sebagai halaman pertama yang ditampilkan
import 'pages/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profil App',
      theme: ThemeData(
        primarySwatch: Colors.blue, // Warna utama aplikasi (biru)
        fontFamily: 'Poppins',
      ),

      // Halaman pertama yang ditampilkan saat aplikasi dibuka
      home: const LoginPage(), // Mengarahkan ke halaman login
    );
  }
}
