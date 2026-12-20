import 'package:quizz_app/features/remainquizz/data/models/parser_json.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/util/API/server_url.dart';

class MataPelajaranModel extends MataPelajaran {
  const MataPelajaranModel({
    required super.nama,
    required super.jumlahKuis,
    required super.jumlahDikerjakan,
    required super.jumlahLulus,
    required super.progresPersen,
    super.gambarUrl,
    super.namaKelas,
  });

  factory MataPelajaranModel.fromJson(Map<String, dynamic> json) {
    final kelas = json['kelas'];
    return MataPelajaranModel(
      nama: json['nama'] as String,
      gambarUrl: ServerUrl.perbaikiHost(json['gambar_url'] as String?),
      namaKelas: kelas is Map ? kelas['nama'] as String? : null,
      jumlahKuis: json['jumlah_kuis'] as int,
      jumlahDikerjakan: json['jumlah_dikerjakan'] as int,
      jumlahLulus: json['jumlah_lulus'] as int,
      progresPersen: json['progres_persen'] as int,
    );
  }
}

class RingkasanPercobaanModel extends RingkasanPercobaan {
  const RingkasanPercobaanModel({
    required super.id,
    required super.mulaiPada,
    super.nilai,
    super.lulus,
    super.dikumpulkanPada,
  });

  factory RingkasanPercobaanModel.fromJson(Map<String, dynamic> json) {
    return RingkasanPercobaanModel(
      id: json['id'] as int,
      nilai: json['score'] as int?,
      lulus: json['is_passed'] as bool?,
      mulaiPada: bacaWaktu(json['started_at']) ?? DateTime.now(),
      dikumpulkanPada: bacaWaktu(json['submitted_at']),
    );
  }
}

class KuisModel extends Kuis {
  const KuisModel({
    required super.id,
    required super.judul,
    required super.mataPelajaran,
    required super.nilaiKelulusan,
    required super.jumlahSoal,
    required super.butuhKodeAkses,
    super.deskripsi,
    super.namaGuru,
    super.durasi,
    super.mulaiPada,
    super.berakhirPada,
    super.gambarMapelUrl,
    super.percobaanTerakhir,
  });

  factory KuisModel.fromJson(Map<String, dynamic> json) {
    final menit = json['duration_minutes'] as int?;
    final percobaan = json['last_attempt'];

    return KuisModel(
      id: json['id'] as int,
      judul: json['title'] as String,
      mataPelajaran: json['subject'] as String,
      deskripsi: json['description'] as String?,
      namaGuru: json['nama_guru'] as String?,
      durasi: menit == null ? null : Duration(minutes: menit),
      nilaiKelulusan: json['passing_score'] as int,
      jumlahSoal: json['questions_count'] as int? ?? 0,
      mulaiPada: bacaWaktu(json['start_at']),
      berakhirPada: bacaWaktu(json['end_at']),
      butuhKodeAkses: json['requires_access_code'] == true,
      gambarMapelUrl: ServerUrl.perbaikiHost(
        (json['image_url'] ?? json['subject_image_url']) as String?,
      ),
      percobaanTerakhir: percobaan is Map<String, dynamic>
          ? RingkasanPercobaanModel.fromJson(percobaan)
          : null,
    );
  }
}
