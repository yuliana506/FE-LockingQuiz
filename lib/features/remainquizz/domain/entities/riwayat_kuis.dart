import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';

class RiwayatKuis {
  const RiwayatKuis({
    required this.percobaanId,
    required this.kuisId,
    required this.judul,
    required this.mataPelajaran,
    required this.nilaiKelulusan,
    required this.jumlahSoal,
    required this.berlangsung,
    required this.bisaDibahas,
    this.namaGuru,
    this.gambarUrl,
    this.durasi,
    this.nilai,
    this.lulus,
  });

  final int percobaanId;
  final int kuisId;
  final String judul;
  final String mataPelajaran;
  final int nilaiKelulusan;
  final int jumlahSoal;
  final bool berlangsung;
  final bool bisaDibahas;
  final String? namaGuru;
  final String? gambarUrl;
  final Duration? durasi;
  final int? nilai;
  final bool? lulus;

  /// Dipakai untuk melanjutkan pengerjaan.
  Kuis keKuis() => Kuis(
    id: kuisId,
    judul: judul,
    mataPelajaran: mataPelajaran,
    nilaiKelulusan: nilaiKelulusan,
    jumlahSoal: jumlahSoal,
    butuhKodeAkses: false,
    namaGuru: namaGuru,
    durasi: durasi,
    gambarMapelUrl: gambarUrl,
  );
}