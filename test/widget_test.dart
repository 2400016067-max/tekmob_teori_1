import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// Pastikan nama package 'tekmob_teori1' sesuai dengan nama proyekmu di pubspec.yaml
import 'package:tekmob_teori1/main.dart';

void main() {
  testWidgets('Task Reminder Smoke Test', (WidgetTester tester) async {
    // 1. Build aplikasi kita dan picu frame pertama.
    // Kita panggil TaskReminderApp, bukan MyApp lagi.
    await tester.pumpWidget(const TaskReminderApp());

    // 2. Verifikasi apakah halaman utama muncul dengan judul yang benar.
    // Di HomeScreen kita menulis 'Daftar Tugas'.
    expect(find.text('Daftar Tugas'), findsOneWidget);

    // 3. Verifikasi apakah ada tombol untuk menambah tugas.
    // Kita mencari tombol yang memiliki ikon Icons.add.
    expect(find.byIcon(Icons.add), findsOneWidget);

    // 4. Simulasi interaksi: Tekan tombol tambah tugas.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle(); // Tunggu sampai animasi perpindahan layar selesai.

    // 5. Verifikasi apakah kita sudah berpindah ke layar "Tambah Tugas Baru".
    expect(find.text('Tambah Tugas Baru'), findsOneWidget);
  });
}