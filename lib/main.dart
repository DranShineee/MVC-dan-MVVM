import 'package:flutter/material.dart';

import 'mvc/layar_mvc.dart';
import 'mvvm/layar_mvvm.dart';

void main() {
  runApp(const AplikasiTugas());
}

class AplikasiTugas extends StatelessWidget {
  const AplikasiTugas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Tugas',
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const Beranda(),
    );
  }
}

class Beranda extends StatelessWidget {
  const Beranda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tugas')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LayarMvc()),
              ),
              child: const Text('Buka MVC'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LayarMvvm()),
              ),
              child: const Text('Buka MVVM'),
            ),
          ],
        ),
      ),
    );
  }
}