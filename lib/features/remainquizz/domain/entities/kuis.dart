/// Satu mata pelajaran beserta progres siswa di dalamnya.
class MataPelajaran {
  const MataPelajaran({
    required this.nama,
    required this.jumlahKuis,
    required this.jumlahDikerjakan,
    required this.jumlahLulus,
    required this.progresPersen,
    this.gambarUrl,
    this.namaKelas,
  });

  final String nama;
  final String? gambarUrl;
  final String? namaKelas;
  final int jumlahKuis;
  final int jumlahDikerjakan;
  final int jumlahLulus;
  final int progresPersen;
}

/// Ringkasan percobaan terakhir siswa pada sebuah kuis.
class RingkasanPercobaan {
  const RingkasanPercobaan({
    required this.id,
    required this.mulaiPada,
    this.nilai,
    this.lulus,
    this.dikumpulkanPada,
  });

  final int id;
  final int? nilai;
  final bool? lulus;
  final DateTime mulaiPada;
  final DateTime? dikumpulkanPada;

  bool get sedangBerlangsung => dikumpulkanPada == null;
}

class Kuis {
  const Kuis({
    required this.id,
    required this.judul,
    required this.mataPelajaran,
    required this.nilaiKelulusan,
    required this.jumlahSoal,
    required this.butuhKodeAkses,
    this.deskripsi,
    this.namaGuru,
    this.durasi,
    this.mulaiPada,
    this.berakhirPada,
    this.gambarMapelUrl,
    this.percobaanTerakhir,
  });

  final int id;
  final String judul;
  final String mataPelajaran;
  final String? deskripsi;
  final String? namaGuru;

  /// Null berarti tanpa batas waktu.
  final Duration? durasi;
  final int nilaiKelulusan;
  final int jumlahSoal;
  final DateTime? mulaiPada;
  final DateTime? berakhirPada;
  final bool butuhKodeAkses;
  final String? gambarMapelUrl;
  final RingkasanPercobaan? percobaanTerakhir;

  bool get sudahLulus => percobaanTerakhir?.lulus == true;

  bool get sedangDikerjakan => percobaanTerakhir?.sedangBerlangsung ?? false;

  /// Sudah pernah dikumpulkan tetapi belum lulus, jadi boleh remidi.
  bool get perluRemidi {
    final percobaan = percobaanTerakhir;
    return percobaan != null &&
        !percobaan.sedangBerlangsung &&
        percobaan.lulus == false;
  }
}