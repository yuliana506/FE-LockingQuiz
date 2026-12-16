import 'package:quizz_app/features/remainquizz/domain/entities/hasi_kuis.dart';

/// Soal diminta setelah percobaan dikumpulkan atau waktunya habis.
/// Controller cukup pindah ke halaman hasil memakai [hasil].
class PercobaanSudahSelesaiException implements Exception {
  const PercobaanSudahSelesaiException(this.hasil);

  final HasilKuis hasil;
}

/// Pembahasan baru terbuka setelah jadwal kuis berakhir.
class PembahasanBelumTerbukaException implements Exception {
  const PembahasanBelumTerbukaException(this.pesan, this.dibukaPada);

  final String pesan;
  final DateTime? dibukaPada;
}