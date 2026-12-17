import 'package:quizz_app/features/remainquizz/domain/entities/hasi_kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/pengerjaan.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/riwayat_kuis.dart';

abstract class KuisRepository {
  Future<List<MataPelajaran>> ambilDaftarMapel();

  /// Tanpa [mataPelajaran] berarti semua kuis yang tersedia untuk kelas siswa.
  Future<List<Kuis>> ambilDaftarKuis({String? mataPelajaran});

  Future<Kuis> ambilDetailKuis(int kuisId);

  /// Mengembalikan id percobaan. Kalau masih ada percobaan berjalan, itu yang dilanjutkan.
  Future<int> mulaiPercobaan(int kuisId, {String? kodeAkses});

  Future<SesiPengerjaan> ambilSesiPengerjaan(int percobaanId);

  /// [pilihanId] null berarti menghapus jawaban.
  Future<void> simpanJawaban(
    int percobaanId, {
    required int soalId,
    int? pilihanId,
  });

  Future<HasilKuis> kumpulkanJawaban(int percobaanId);

  Future<HasilKuis> ambilHasil(int percobaanId);

  Future<Pembahasan> ambilPembahasan(int percobaanId);

  Future<List<RiwayatKuis>> ambilRiwayat();

  Future<({bool terkunci, int jumlah, int maks, String pesan})> laporPelanggaran(
    int percobaanId, {
    required String jenis,
    String? keterangan,
  });
}