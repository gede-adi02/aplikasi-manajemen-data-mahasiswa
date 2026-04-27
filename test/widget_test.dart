import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasitest1/main.dart'; // Pastikan 'aplikasitest1' sesuai nama project Anda

void main() {
  testWidgets('Cek apakah aplikasi berhasil dimuat', (WidgetTester tester) async {
    // Membangun aplikasi kita
    await tester.pumpWidget(const StudentApp());

    // Memastikan judul "Manajemen Data Mahasiswa" muncul di layar
    expect(find.text('Manajemen Data Mahasiswa'), findsOneWidget);
  });
}