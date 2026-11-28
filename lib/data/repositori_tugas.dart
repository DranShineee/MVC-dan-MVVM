import '../model/tugas.dart';

class RepositoriTugas {
  final List<Tugas> _daftar = <Tugas>[];
  int _idBerikutnya = 1;

  List<Tugas> get daftar => List.unmodifiable(_daftar);

  void tambah(String judul) {
    _daftar.add(
      Tugas(
        id: _idBerikutnya++,
        judul: judul,
      ),
    );
  }

  void ubahStatus(int id) {
    final index = _daftar.indexWhere((tugas) => tugas.id == id);
    if (index == -1) return;

    final tugas = _daftar[index];
    _daftar[index] = tugas.copyWith(selesai: !tugas.selesai);
  }
}