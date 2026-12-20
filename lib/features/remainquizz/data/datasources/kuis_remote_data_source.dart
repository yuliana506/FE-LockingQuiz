import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart'
    show ApiException;
import 'package:quizz_app/features/onboarding/validator/biodata_validators.dart';
import 'package:quizz_app/features/remainquizz/data/datasources/kuis_data_source.dart';
import 'package:quizz_app/util/API/api_endpoint.dart';
import 'package:quizz_app/util/auth/auth_session.dart';

class KuisRemoteDataSource implements KuisDataSource {
  static const _batasWaktu = Duration(seconds: 20);

  static const _pesanSesiBerakhir = 'Sesi login berakhir. Silakan masuk lagi.';

  Map<String, String> _headerDenganToken() {
    final token = AuthSession.token;
    if (token == null) {
      unawaited(AuthSession.logout());
      throw ApiException(401, _pesanSesiBerakhir);
    }

    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  Uri _alamat(String path, [Map<String, String>? query]) =>
      Uri.parse(ApiEndpoint.baseUrl + path).replace(queryParameters: query);

  Future<Map<String, dynamic>> _ambil(
    String path, {
    Map<String, String>? query,
  }) async {
    final respons = await http
        .get(_alamat(path, query), headers: _headerDenganToken())
        .timeout(_batasWaktu);
    return _tangani(respons);
  }

  Future<Map<String, dynamic>> _kirim(
    String path, {
    Map<String, dynamic> isi = const {},
  }) async {
    final respons = await http
        .post(
          _alamat(path),
          headers: _headerDenganToken(),
          body: jsonEncode(isi),
        )
        .timeout(_batasWaktu);
    return _tangani(respons);
  }

  Map<String, dynamic> _tangani(http.Response respons) {
    Map<String, dynamic> isi = {};
    try {
      final hasil = jsonDecode(respons.body);
      if (hasil is Map<String, dynamic>) isi = hasil;
    } catch (_) {}

    final status = respons.statusCode;
    if (status == 200 || status == 201) return isi;

    if (status == 401) {
      // Penanganan 401 satu pintu: controller kuis tidak perlu memanggil logout lagi.
      unawaited(AuthSession.logout());
      throw ApiExceptionDenganIsi(401, _pesanSesiBerakhir, isi);
    }

    if (status == 422) {
      final galat = ServerValidationError.fromJson(isi);
      throw ApiExceptionDenganIsi(422, galat.general, isi, galat.fieldErrors);
    }

    if (status == 429) {
      throw ApiExceptionDenganIsi(
        429,
        'Terlalu banyak percobaan. Tunggu sebentar lalu coba lagi.',
        isi,
      );
    }

    // 423 (akun terkunci), 403, 404, 409, dan 5xx memakai pesan dari server.
    throw ApiExceptionDenganIsi(
      status,
      (isi['message'] ?? 'Terjadi kesalahan server ($status).').toString(),
      isi,
    );
  }

  Map<String, dynamic> _bagian(Map<String, dynamic> isi, String kunci) {
    final nilai = isi[kunci];
    if (nilai is! Map<String, dynamic>) {
      throw ApiException(500, 'Respons server tidak lengkap. Coba lagi.');
    }
    return nilai;
  }

  List<Map<String, dynamic>> _daftar(Map<String, dynamic> isi, String kunci) {
    final nilai = isi[kunci];
    if (nilai is! List) {
      throw ApiException(500, 'Respons server tidak lengkap. Coba lagi.');
    }
    return nilai.cast<Map<String, dynamic>>();
  }

  @override
  Future<List<Map<String, dynamic>>> ambilDaftarMapel() async =>
      _daftar(await _ambil(ApiEndpoint.kuis.daftarMapel), 'mapel');

  @override
  Future<List<Map<String, dynamic>>> ambilDaftarKuis({
    String? mataPelajaran,
  }) async {
    final isi = await _ambil(
      ApiEndpoint.kuis.daftarKuis,
      query: mataPelajaran == null ? null : {'mapel': mataPelajaran},
    );
    return _daftar(isi, 'quizzes');
  }

  @override
  Future<Map<String, dynamic>> ambilDetailKuis(int kuisId) async =>
      _bagian(await _ambil(ApiEndpoint.kuis.detailKuis(kuisId)), 'quiz');

  @override
  Future<Map<String, dynamic>> mulaiPercobaan(
    int kuisId, {
    String? kodeAkses,
  }) async {
    final isi = await _kirim(
      ApiEndpoint.kuis.mulaiPercobaan(kuisId),
      isi: {if (kodeAkses != null) 'kode_akses': kodeAkses},
    );
    return _bagian(isi, 'attempt');
  }

  @override
  Future<Map<String, dynamic>> ambilSesiPengerjaan(int percobaanId) =>
      _ambil(ApiEndpoint.kuis.percobaan(percobaanId));

  @override
  Future<void> simpanJawaban(
    int percobaanId, {
    required int soalId,
    int? pilihanId,
  }) async {
    await _kirim(
      ApiEndpoint.kuis.simpanJawaban(percobaanId),
      isi: {'question_id': soalId, 'question_option_id': pilihanId},
    );
  }

  @override
  Future<Map<String, dynamic>> kumpulkanJawaban(int percobaanId) async =>
      _bagian(await _kirim(ApiEndpoint.kuis.kumpulkan(percobaanId)), 'result');

  @override
  Future<Map<String, dynamic>> ambilHasil(int percobaanId) async =>
      _bagian(await _ambil(ApiEndpoint.kuis.hasil(percobaanId)), 'result');

  @override
  Future<Map<String, dynamic>> ambilPembahasan(int percobaanId) =>
      _ambil(ApiEndpoint.kuis.pembahasan(percobaanId));

  @override
  Future<List<Map<String, dynamic>>> ambilRiwayat() async =>
      _daftar(await _ambil(ApiEndpoint.kuis.riwayat), 'riwayat');

  @override
  Future<Map<String, dynamic>> laporPelanggaran(
    int percobaanId, {
    required String jenis,
    String? keterangan,
  }) => _kirim(
    ApiEndpoint.kuis.pelanggaran(percobaanId),
    isi: {'jenis': jenis, 'keterangan': keterangan},
  );

  @override
  Future<void> tebusToken(String token) async {
    await _kirim(ApiEndpoint.kuis.tebusToken, isi: {'token': token});
  }
}
