import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pertemuan_8/main.dart';
import 'package:pertemuan_8/screens/register_screen.dart';

void main() {
  testWidgets('LoginScreen dapat membuka RegisterScreen dan kembali', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    expect(find.text('Belum punya akun? Daftar'), findsOneWidget);
    await tester.tap(find.text('Belum punya akun? Daftar'));
    await tester.pumpAndSettle();

    expect(find.text('Daftar Akun'), findsOneWidget);
    expect(find.text('Sudah punya akun? Login'), findsOneWidget);

    await tester.tap(find.text('Sudah punya akun? Login'));
    await tester.pumpAndSettle();

    expect(find.text('Login Firebase'), findsOneWidget);
  });

  testWidgets('RegisterScreen memvalidasi input kosong & tidak valid', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

    await tester.tap(find.widgetWithText(ElevatedButton, 'Daftar'));
    await tester.pump();

    expect(find.text('Nama lengkap wajib diisi'), findsOneWidget);
    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Password wajib diisi'), findsOneWidget);
    expect(find.text('Konfirmasi password wajib diisi'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Firlo');
    await tester.enterText(find.byType(TextFormField).at(1), 'bukan-email');
    await tester.enterText(find.byType(TextFormField).at(2), '123');
    await tester.enterText(find.byType(TextFormField).at(3), '456');

    await tester.tap(find.widgetWithText(ElevatedButton, 'Daftar'));
    await tester.pump();

    expect(find.text('Format email tidak valid'), findsOneWidget);
    expect(find.text('Password minimal 6 karakter'), findsOneWidget);
    expect(find.text('Konfirmasi password tidak sama'), findsOneWidget);
  });
}
