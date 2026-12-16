import 'package:quizz_app/features/remainquizz/domain/entities/pengerjaan.dart';

class HasilKuis {
  const HasilKuis({
    required this.percobaanId,
    required this.kuisId,
    required this.nilai,
    required this.lulus,
    required this.nilaiKelulusan,
    required this.jumlahBenar,
    required this.jumlahSoal,
    required this.poinDiperoleh,
    required this.poinTotal,
    required this.mulaiPada,
    required this.dikumpulkanPada,
  });

  final int percobaanId;
  final int kuisId;
  final int nilai;
  final bool lulus;
  final int nilaiKelulusan;
  final int jumlahBenar;
  final int jumlahSoal;
  final int poinDiperoleh;
  final int poinTotal;
  final DateTime mulaiPada;
  final DateTime dikumpulkanPada;

  /// Soal yang tidak dijawab dihitung salah.
  int get jumlahSalah => jumlahSoal - jumlahBenar;

  Duration get lamaPengerjaan => dikumpulkanPada.difference(mulaiPada);
}

class SoalPembahasan {
  const SoalPembahasan({
    required this.soal,
    required this.jawabanBenar,
    this.idPilihanBenar,
    this.alasan,
  });

  /// `soal.idPilihanTerpilih` berisi jawaban siswa.
  final Soal soal;
  final int? idPilihanBenar;
  final bool jawabanBenar;

  /// Alasan jawaban dari guru. Null bila guru tidak menulisnya.
  final String? alasan;
}

class Pembahasan {
  const Pembahasan({required this.hasil, required this.daftarSoal});

  final HasilKuis hasil;
  final List<SoalPembahasan> daftarSoal;
}