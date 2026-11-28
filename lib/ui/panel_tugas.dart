import 'package:flutter/material.dart';

import '../model/tugas.dart';

class PanelTugas extends StatefulWidget {
  const PanelTugas({
    super.key,
    required this.judul,
    required this.daftar,
    required this.jumlahSelesai,
    required this.totalTugas,
    required this.galat,
    required this.filterBelumSelesai,
    required this.onTambah,
    required this.onUbahStatus,
    required this.onFilterBerubah,
  });

  final String judul;
  final List<Tugas> daftar;
  final int jumlahSelesai;
  final int totalTugas;
  final String? galat;
  final bool filterBelumSelesai;
  final bool Function(String) onTambah;
  final void Function(int) onUbahStatus;
  final ValueChanged<bool> onFilterBerubah;

  @override
  State<PanelTugas> createState() => _PanelTugasState();
}

class _PanelTugasState extends State<PanelTugas> {
  final _judulController = TextEditingController();

  @override
  void dispose() {
    _judulController.dispose();
    super.dispose();
  }

  void _tambah() {
    final berhasil = widget.onTambah(_judulController.text);
    if (berhasil) _judulController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final belumAdaTugas = widget.totalTugas == 0;
    final kosongKarenaFilter = !belumAdaTugas && widget.daftar.isEmpty;

    return Scaffold(
      appBar: AppBar(title: Text(widget.judul)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              key: const ValueKey('judul-tugas'),
              controller: _judulController,
              decoration: InputDecoration(
                labelText: 'Judul tugas',
                errorText: widget.galat,
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (_) => _tambah(),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _tambah,
              child: const Text('Tambah tugas'),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                FilterChip(
                  key: const ValueKey('filter-belum-selesai'),
                  label: const Text('Belum selesai'),
                  selected: widget.filterBelumSelesai,
                  onSelected: widget.onFilterBerubah,
                ),
                const Spacer(),
                Text(
                  '${widget.jumlahSelesai} dari ${widget.totalTugas} selesai',
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (belumAdaTugas)
              const Text('Belum ada tugas.')
            else if (kosongKarenaFilter)
              const Text('Tidak ada tugas yang belum selesai.')
            else
              Expanded(
                child: ListView.builder(
                  itemCount: widget.daftar.length,
                  itemBuilder: (context, index) {
                    final tugas = widget.daftar[index];
                    return CheckboxListTile(
                      value: tugas.selesai,
                      onChanged: (_) => widget.onUbahStatus(tugas.id),
                      title: Text(tugas.judul),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}