
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prak_arsitektur_tugas/main.dart';

void main() {
  for (final mode in ['MVC', 'MVVM']) {
    testWidgets('$mode memperbarui form dan ringkasan', (tester) async {
      await tester.pumpWidget(const AplikasiTugas());

      // Membuka halaman sesuai mode
      await tester.tap(find.text('Buka $mode'));
      await tester.pumpAndSettle();

      final input = find.byKey(const ValueKey('judul-tugas'));
      final tambah = find.text('Tambah tugas');

      // Menguji input tidak valid
      await tester.enterText(input, 'UI');
      await tester.tap(tambah);
      await tester.pumpAndSettle();

      expect(find.text('Judul minimal 4 karakter.'), findsOneWidget);
      expect(find.text('Belum ada tugas.'), findsOneWidget);

      // Menguji penambahan tugas valid
      await tester.enterText(input, 'Rancang UI Flutter');
      await tester.tap(tambah);
      await tester.pumpAndSettle();

      expect(find.text('Rancang UI Flutter'), findsOneWidget);
      expect(find.text('0 dari 1 selesai'), findsOneWidget);

      // Menguji perubahan status menjadi selesai
      await tester.tap(find.byType(CheckboxListTile));
      await tester.pumpAndSettle();

      expect(find.text('1 dari 1 selesai'), findsOneWidget);

      // Menguji perubahan status kembali menjadi belum selesai
      await tester.tap(find.byType(CheckboxListTile));
      await tester.pumpAndSettle();

      expect(find.text('0 dari 1 selesai'), findsOneWidget);
    });
  }
}
