// File: lib/main.dart

import 'package:flutter/material.dart';
import 'student_page.dart'; // Impor file halaman yang akan kita buat

void main() {
  runApp(const StudentApp());
}

class StudentApp extends StatelessWidget {
  const StudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Manajemen Data Mahasiswa',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const StudentFormPage(), // Menampilkan halaman utama
    );
  }
}