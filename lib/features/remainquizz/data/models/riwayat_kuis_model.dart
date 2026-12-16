import 'package:quizz_app/features/remainquizz/domain/entities/riwayat_kuis.dart';
import 'package:quizz_app/util/API/server_url.dart';

class RiwayatKuisModel extends RiwayatKuis {
  const RiwayatKuisModel({
    required super.percobaanId,
    required super.kuisId,
    required super.judul,
    required super.mataPelajaran,
    required super.nilaiKelulusan,
    required super.jumlahSoal,
    required super.berlangsung,
    required super.bisaDibahas,
    super.namaGuru,
    super.gambarUrl,
    super.durasi,
    super.nilai,
    super.lulus,
  });

  factory RiwayatKuisModel.fromJson(Map<String, dynamic> json) {
    final kuis = json['quiz'] as Map<String, dynamic>;
    final menit = kuis['duration_minutes'] as int?;

    return RiwayatKuisModel(
      percobaanId: json['attempt_id'] as int,
      kuisId: kuis['id'] as int,
      judul: kuis['title'] as String,
      mataPelajaran: kuis['subject'] as String,
      namaGuru: kuis['nama_guru'] as String?,
      gambarUrl: ServerUrl.perbaikiHost(kuis['gambar_url'] as String?),
      durasi: menit == null ? null : Duration(minutes: menit),
      nilaiKelulusan: json['passing_score'] as int,
      jumlahSoal: json['total_questions'] as int? ?? 0,
      berlangsung: json['status'] == 'berlangsung',
      bisaDibahas: json['bisa_review'] == true,
      nilai: json['score'] as int?,
      lulus: json['is_passed'] as bool?,
    );
  }
}