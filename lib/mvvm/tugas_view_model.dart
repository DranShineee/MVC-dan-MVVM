
import 'package:flutter/foundation.dart';

import '../data/repositori_tugas.dart';
import '../model/tugas.dart';

class TugasViewModel extends ChangeNotifier {
  TugasViewModel(this._repo);

  final RepositoriTugas _repo;
  String? _galat;
  bool _filterBelumSelesai = false;

  // Seluruh tugas yang tersimpan.
  List<Tugas> get daftar => _repo.daftar;

  String? get galat => _galat;

  int get jumlahSelesai =>
      daftar.where((tugas) => tugas.selesai).length;

  // Status filter.
  bool get filterBelumSelesai => _filterBelumSelesai;

  // Tugas yang ditampilkan sesuai filter.
  List<Tugas> get daftarTerlihat {
    if (!_filterBelumSelesai) return daftar;

    return daftar.where((tugas) => !tugas.selesai).toList();
  }

  bool tambah(String input) {
    _galat = validasiJudul(input);
    final berhasil = _galat == null;

    if (berhasil) {
      _repo.tambah(input.trim());
    }

    notifyListeners();
    return berhasil;
  }

  void ubahStatus(int id) {
    _repo.ubahStatus(id);
    notifyListeners();
  }

  void ubahFilter(bool aktif) {
    _filterBelumSelesai = aktif;
    notifyListeners();
  }
}
