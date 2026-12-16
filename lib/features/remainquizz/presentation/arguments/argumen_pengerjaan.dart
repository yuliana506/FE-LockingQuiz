import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/pengerjaan.dart';

class ArgumenPengerjaan {
  const ArgumenPengerjaan({
    required this.kuis,
    required this.percobaanId,
    this.sesiAwal,
  });

  final Kuis kuis;
  final int percobaanId;

  /// Soal yang sudah dimuat layar loading. Kalau kosong, controller memuat sendiri.
  final SesiPengerjaan? sesiAwal;
}