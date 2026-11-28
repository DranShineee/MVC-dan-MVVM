class Tugas {
  const Tugas({
    required this.id,
    required this.judul,
    this.selesai = false,
  });

  final int id;
  final String judul;
  final bool selesai;

  Tugas copyWith({
    int? id,
    String? judul,
    bool? selesai,
  }) {
    return Tugas(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      selesai: selesai ?? this.selesai,
    );
  }
}

String? validasiJudul(String input) {
  if (input.trim().length < 4) {
    return 'Judul minimal 4 karakter.';
  }
  return null;
}