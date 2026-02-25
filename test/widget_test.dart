// test/widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app_name_nim/main.dart';

void main() {
  testWidgets('Aplikasi menampilkan nama dan NIM', (WidgetTester tester) async {
    // Build aplikasi
    await tester.pumpWidget(const MyApp());

    // Tunggu sampai widget selesai dirender
    await tester.pumpAndSettle();

    // Cek apakah AppBar menampilkan judul yang benar
    expect(find.text('Identitas Mahasiswa'), findsOneWidget);

    // Cek apakah nama "Ahmad Fikri Ramadhan" ditampilkan
    expect(find.text('NAMA: Ahmad Fikri Ramadhan'), findsOneWidget);

    // Cek apakah NIM "3124521049" ditampilkan
    expect(find.text('NIM: 3124521049'), findsOneWidget);

    // Cek apakah elemen lain ada
    expect(find.byType(CircleAvatar), findsOneWidget);
    expect(find.text('Flutter Developer'), findsOneWidget);
  });
}