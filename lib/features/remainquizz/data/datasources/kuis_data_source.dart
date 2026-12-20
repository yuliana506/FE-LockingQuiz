import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart'
    show ApiException;

/// ApiException yang membawa isi respons, untuk kasus ketika isinya penting
/// (mis. 422 yang membawa `result`, atau 403 yang membawa `dibuka_pada`).
class ApiExceptionDenganIsi extends ApiException {
  ApiExceptionDenganIsi(
    int statusCode,
    String message,
    this.isi, [
    Map<String, String> fieldErrors = const {},
  ]) : super(statusCode, message, fieldErrors);

  final Map<String, dynamic> isi;
}

/// Mengembalikan JSON mentah dari server. Pengubahan ke objek dilakukan repository.
abstract class KuisDataSource {
  Future<List<Map<String, dynamic>>> ambilDaftarMapel();

  Future<List<Map<String, dynamic>>> ambilDaftarKuis({String? mataPelajaran});

  Future<Map<String, dynamic>> ambilDetailKuis(int kuisId);

  /// Mengembalikan data percobaan (berisi `id`).
  Future<Map<String, dynamic>> mulaiPercobaan(int kuisId, {String? kodeAkses});

  Future<Map<String, dynamic>> ambilSesiPengerjaan(int percobaanId);
  Future<List<Map<String, dynamic>>> ambilRiwayat();

  Future<void> simpanJawaban(
    int percobaanId, {
    required int soalId,
    int? pilihanId,
  });

  /// Mengembalikan isi `result`.
  Future<Map<String, dynamic>> kumpulkanJawaban(int percobaanId);

  /// Mengembalikan isi `result`.
  Future<Map<String, dynamic>> ambilHasil(int percobaanId);

  /// Mengembalikan seluruh respons (`result` dan `questions`).
  Future<Map<String, dynamic>> ambilPembahasan(int percobaanId);
  Future<Map<String, dynamic>> laporPelanggaran(
    int percobaanId, {
    required String jenis,
    String? keterangan,
  });

  Future<void> tebusToken(String token);
}
