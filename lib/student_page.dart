// File: lib/student_page.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class StudentFormPage extends StatefulWidget {
  const StudentFormPage({super.key});

  @override
  State<StudentFormPage> createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  final List<Map<String, String>> _studentList = [];
  
  // Variabel untuk mengontrol visibilitas list
  bool _isListVisible = false; 

  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _jurusanController = TextEditingController();

  void _simpanData() {
    String nim = _nimController.text.trim();
    String nama = _namaController.text.trim();
    String jurusan = _jurusanController.text.trim();

    if (nim.isEmpty || nama.isEmpty || jurusan.isEmpty) {
      _showSnackBar("Semua field wajib diisi!", Colors.red);
      return;
    }

    bool isDuplicate = _studentList.any((element) => element['nim'] == nim);
    if (isDuplicate) {
      _showSnackBar("NIM $nim sudah terdaftar!", Colors.orange);
      return;
    }

    setState(() {
      _studentList.add({
        'nim': nim,
        'nama': nama,
        'jurusan': jurusan,
      });
    });

    _clearForm();
    _showSnackBar("Data $nama berhasil disimpan", Colors.green);
  }

  void _hapusData() {
    String nim = _nimController.text.trim();
    
    if (nim.isEmpty) {
      _showSnackBar("Masukkan NIM untuk menghapus", Colors.red);
      return;
    }

    bool found = _studentList.any((element) => element['nim'] == nim);

    if (found) {
      setState(() {
        _studentList.removeWhere((element) => element['nim'] == nim);
      });
      _showSnackBar("Data dengan NIM $nim telah dihapus", Colors.blue);
      _clearForm();
    } else {
      _showSnackBar("NIM tidak ditemukan", Colors.grey);
    }
  }

  // Fungsi untuk tombol Tampil
  void _toggleTampilData() {
    setState(() {
      _isListVisible = !_isListVisible;
    });
  }

  void _clearForm() {
    _nimController.clear();
    _namaController.clear();
    _jurusanController.clear();
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manajemen Data Mahasiswa"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _nimController,
                      decoration: const InputDecoration(labelText: 'NIM', prefixIcon: Icon(Icons.badge)),
                      keyboardType: TextInputType.number,
                    ),
                    TextField(
                      controller: _namaController,
                      decoration: const InputDecoration(labelText: 'Nama Lengkap', prefixIcon: Icon(Icons.person)),
                    ),
                    TextField(
                      controller: _jurusanController,
                      decoration: const InputDecoration(labelText: 'Jurusan', prefixIcon: Icon(Icons.school)),
                    ),
                    const SizedBox(height: 20),
                    // Baris Tombol Aksi
                    Wrap(
                      spacing: 8.0,
                      runSpacing: 8.0,
                      alignment: WrapAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _simpanData,
                          icon: const Icon(Icons.save),
                          label: const Text("Simpan"),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade100),
                        ),
                        ElevatedButton.icon(
                          onPressed: _toggleTampilData,
                          icon: Icon(_isListVisible ? Icons.visibility_off : Icons.visibility),
                          label: Text(_isListVisible ? "Sembunyikan" : "Tampil"),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade100),
                        ),
                        ElevatedButton.icon(
                          onPressed: _hapusData,
                          icon: const Icon(Icons.delete),
                          label: const Text("Hapus"),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade100),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () {
                        if (kIsWeb) {
                          _showSnackBar("Fitur keluar tidak tersedia di Web", Colors.orange);
                        } else {
                          exit(0);
                        }
                      },
                      child: const Text("Keluar Aplikasi", style: TextStyle(color: Colors.red)),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // Area Kondisional: Hanya muncul jika _isListVisible true
            if (_isListVisible) ...[
              const Divider(),
              const Text("Daftar Mahasiswa", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Expanded(
                child: _studentList.isEmpty
                    ? const Center(child: Text("Belum ada data yang tersimpan."))
                    : ListView.builder(
                        itemCount: _studentList.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            child: ListTile(
                              leading: CircleAvatar(child: Text("${index + 1}")),
                              title: Text(_studentList[index]['nama'] ?? ""),
                              subtitle: Text("NIM: ${_studentList[index]['nim']} | ${_studentList[index]['jurusan']}"),
                              trailing: const Icon(Icons.chevron_right),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nimController.dispose();
    _namaController.dispose();
    _jurusanController.dispose();
    super.dispose();
  }
}