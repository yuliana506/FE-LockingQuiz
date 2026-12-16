import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:quizz_app/features/onboarding/validator/biodata_validators.dart';
import 'package:quizz_app/util/API/api_endpoint.dart';

/// Error dari server (status bukan 200/201).
/// Untuk 422, [fieldErrors] berisi pesan per field dari Laravel.
class ApiException implements Exception {
  final int statusCode;
  final String message;
  final Map<String, String> fieldErrors;

  ApiException(this.statusCode, this.message, [this.fieldErrors = const {}]);

  /// Pesan yang ditampilkan ke user: pesan field pertama, kalau ada.
  String get displayMessage =>
      fieldErrors.isNotEmpty ? fieldErrors.values.first : message;

  @override
  String toString() => displayMessage;
}

class BiodataRepository {
  static const _timeout = Duration(seconds: 20);

  // Accept: application/json wajib supaya Laravel membalas 422 dalam JSON
  final Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<Map<String, dynamic>> _handle(http.Response res) async {
    Map<String, dynamic> json = {};
    try {
      final decoded = jsonDecode(res.body);
      if (decoded is Map<String, dynamic>) json = decoded;
    } catch (_) {
      // body bukan JSON (misalnya halaman error 500)
    }

    if (res.statusCode == 200 || res.statusCode == 201) return json;

    if (res.statusCode == 422) {
      final err = ServerValidationError.fromJson(json);
      throw ApiException(422, err.general, err.fieldErrors);
    }

    throw ApiException(
      res.statusCode,
      (json['message'] ?? 'Terjadi kesalahan server (${res.statusCode}).')
          .toString(),
    );
  }

  Uri _uri(String path) => Uri.parse(ApiEndpoint.baseUrl + path);

  Future<Map<String, dynamic>> _get(String path) async =>
      _handle(await http.get(_uri(path), headers: _headers).timeout(_timeout));

  Future<Map<String, dynamic>> _post(String path) async =>
      _handle(await http.post(_uri(path), headers: _headers).timeout(_timeout));

  Future<Map<String, dynamic>> _put(
    String path,
    Map<String, dynamic> body,
  ) async => _handle(
    await http
        .put(_uri(path), headers: _headers, body: jsonEncode(body))
        .timeout(_timeout),
  );

  // ---------- Data pilihan ----------
  Future<Map<String, dynamic>> fetchJurusan() =>
      _get(ApiEndpoint.biodata.jurusan);

  Future<Map<String, dynamic>> fetchTingkat() =>
      _get(ApiEndpoint.biodata.tingkatKelas);

  Future<Map<String, dynamic>> fetchKelas(int id) =>
      _get(ApiEndpoint.biodata.kelas(id));

  // ---------- Biodata ----------
  Future<Map<String, dynamic>> mulai() => _post(ApiEndpoint.biodata.mulai);

  Future<Map<String, dynamic>> show(int id) =>
      _get(ApiEndpoint.biodata.show(id));

  Future<Map<String, dynamic>> simpanNama(int id, String nama) =>
      _put(ApiEndpoint.biodata.nama(id), {'nama_lengkap': nama});

  Future<Map<String, dynamic>> simpanNis(int id, String nis) =>
      _put(ApiEndpoint.biodata.nis(id), {'nis': nis});

  Future<Map<String, dynamic>> simpanJurusan(int id, int jurusanId) =>
      _put(ApiEndpoint.biodata.simpanJurusan(id), {'jurusan_id': jurusanId});

  Future<Map<String, dynamic>> simpanTingkat(int id, int tingkatId) =>
      _put(ApiEndpoint.biodata.simpanTingkat(id), {'tingkat_id': tingkatId});

  Future<Map<String, dynamic>> simpanKelas(int id, int kelasId) =>
      _put(ApiEndpoint.biodata.kelas(id), {'kelas_id': kelasId});
}
