import 'package:quizz_app/features/remainquizz/data/models/parser_json.dart';
import 'package:quizz_app/features/remainquizz/data/models/pengerjaan_model.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/hasi_kuis.dart';

class HasilKuisModel extends HasilKuis {
  const HasilKuisModel({
    required super.percobaanId,
    required super.kuisId,
    required super.nilai,
    required super.lulus,
    required super.nilaiKelulusan,
    required super.jumlahBenar,
    required super.jumlahSoal,
    required super.poinDiperoleh,
    required super.poinTotal,
    required super.mulaiPada,
    required super.dikumpulkanPada,
  });

  factory HasilKuisModel.fromJson(Map<String, dynamic> json) {
    return HasilKuisModel(
      percobaanId: json['id'] as int,
      kuisId: json['quiz_id'] as int,
      nilai: json['score'] as int? ?? 0,
      lulus: json['is_passed'] == true,
      nilaiKelulusan: json['passing_score'] as int,
      jumlahBenar: json['correct_answers'] as int? ?? 0,
      jumlahSoal: json['total_questions'] as int? ?? 0,
      poinDiperoleh: json['points_earned'] as int? ?? 0,
      poinTotal: json['points_total'] as int? ?? 0,
      mulaiPada: bacaWaktu(json['started_at']) ?? DateTime.now(),
      dikumpulkanPada: bacaWaktu(json['submitted_at']) ?? DateTime.now(),
    );
  }
}

class SoalPembahasanModel extends SoalPembahasan {
  const SoalPembahasanModel({
    required super.soal,
    required super.jawabanBenar,
    super.idPilihanBenar,
    super.alasan,
  });

  factory SoalPembahasanModel.fromJson(Map<String, dynamic> json) {
    return SoalPembahasanModel(
      soal: SoalModel.fromJson(json),
      idPilihanBenar: json['correct_option_id'] as int?,
      jawabanBenar: json['is_correct'] == true,
      alasan: json['explanation'] as String?,
    );
  }
}

class PembahasanModel extends Pembahasan {
  const PembahasanModel({required super.hasil, required super.daftarSoal});

  factory PembahasanModel.fromJson(Map<String, dynamic> json) {
    return PembahasanModel(
      hasil: HasilKuisModel.fromJson(json['result'] as Map<String, dynamic>),
      daftarSoal: (json['questions'] as List)
          .map((e) => SoalPembahasanModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}