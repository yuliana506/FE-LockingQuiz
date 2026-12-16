import 'package:quizz_app/features/remainquizz/domain/entities/pengerjaan.dart';
import 'package:quizz_app/util/API/server_url.dart';

class PilihanJawabanModel extends PilihanJawaban {
  const PilihanJawabanModel({required super.id, super.teks, super.gambarUrl});

  factory PilihanJawabanModel.fromJson(Map<String, dynamic> json) {
    return PilihanJawabanModel(
      id: json['id'] as int,
      teks: json['text'] as String?,
      gambarUrl: ServerUrl.perbaikiHost(json['image_url'] as String?),
    );
  }
}

class SoalModel extends Soal {
  const SoalModel({
    required super.id,
    required super.teks,
    required super.poin,
    required super.pilihan,
    super.gambarUrl,
    super.idPilihanTerpilih,
  });

  factory SoalModel.fromJson(Map<String, dynamic> json) {
    return SoalModel(
      id: json['id'] as int,
      teks: json['prompt'] as String,
      poin: json['points'] as int? ?? 1,
      gambarUrl: ServerUrl.perbaikiHost(json['image_url'] as String?),
      idPilihanTerpilih: json['selected_option_id'] as int?,
      pilihan: (json['options'] as List)
          .map((e) => PilihanJawabanModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class SesiPengerjaanModel extends SesiPengerjaan {
  const SesiPengerjaanModel({
    required super.percobaanId,
    required super.daftarSoal,
    super.sisaWaktu,
  });

  factory SesiPengerjaanModel.fromJson(Map<String, dynamic> json) {
    final detik = json['remaining_seconds'] as int?;

    return SesiPengerjaanModel(
      percobaanId: (json['attempt'] as Map<String, dynamic>)['id'] as int,
      sisaWaktu: detik == null ? null : Duration(seconds: detik),
      daftarSoal: (json['questions'] as List)
          .map((e) => SoalModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}