class PilihanJawaban {
  const PilihanJawaban({required this.id, this.teks, this.gambarUrl});

  final int id;

  /// Boleh kosong: pilihan bisa berupa gambar saja.
  final String? teks;
  final String? gambarUrl;
}

class Soal {
  const Soal({
    required this.id,
    required this.teks,
    required this.poin,
    required this.pilihan,
    this.gambarUrl,
    this.idPilihanTerpilih,
  });

  final int id;
  final String teks;
  final int poin;
  final String? gambarUrl;
  final List<PilihanJawaban> pilihan;
  final int? idPilihanTerpilih;
}

/// Isi satu percobaan yang sedang dikerjakan: soal, jawaban tersimpan, dan sisa waktu.
class SesiPengerjaan {
  const SesiPengerjaan({
    required this.percobaanId,
    required this.daftarSoal,
    this.sisaWaktu,
  });

  final int percobaanId;
  final List<Soal> daftarSoal;

  /// Null berarti tanpa batas waktu.
  final Duration? sisaWaktu;

  /// Jawaban yang sudah tersimpan di server: id soal -> id pilihan.
  Map<int, int> get jawabanTersimpan => {
    for (final soal in daftarSoal)
      if (soal.idPilihanTerpilih != null) soal.id: soal.idPilihanTerpilih!,
  };
}