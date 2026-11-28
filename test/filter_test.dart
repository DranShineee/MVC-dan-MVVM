
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prak_arsitektur_tugas/main.dart';

void main() {
  for (final mode in ['MVC', 'MVVM']) {
    testWidgets('$mode dapat memfilter tugas belum selesai',
        (tester) async {
      await tester.pumpWidget(const AplikasiTugas());

      // Membuka halaman MVC atau MVVM.
      await tester.tap(find.text('Buka $mode'));
      await tester.pumpAndSettle();

      final input = find.byKey(const ValueKey('judul-tugas'));
      final tombolTambah = find.text('Tambah tugas');
      final filter = find.byKey(
        const ValueKey('filter-belum-selesai'),
      );

      // Menambahkan tugas pertama.
      await tester.enterText(input, 'Tugas pertama');
      await tester.tap(tombolTambah);
      await tester.pumpAndSettle();

      // Menambahkan tugas kedua.
      await tester.enterText(input, 'Tugas kedua');
      await tester.tap(tombolTambah);
      await tester.pumpAndSettle();

      // Menandai tugas pertama sebagai selesai.
      await tester.tap(find.byType(CheckboxListTile).first);
      await tester.pumpAndSettle();

      expect(find.text('1 dari 2 selesai'), findsOneWidget);

      // Mengaktifkan filter.
      await tester.tap(filter);
      await tester.pumpAndSettle();

      // Hanya tugas kedua yang terlihat.
      expect(find.text('Tugas pertama'), findsNothing);
      expect(find.text('Tugas kedua'), findsOneWidget);

      // Ringkasan tetap menghitung seluruh tugas.
      expect(find.text('1 dari 2 selesai'), findsOneWidget);

      // Menonaktifkan filter.
      await tester.tap(filter);
      await tester.pumpAndSettle();

      // Kedua tugas kembali terlihat.
      expect(find.text('Tugas pertama'), findsOneWidget);
      expect(find.text('Tugas kedua'), findsOneWidget);
    });
  }
}
