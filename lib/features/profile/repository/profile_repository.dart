import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart'
    show ApiException;
import 'package:quizz_app/features/onboarding/validator/biodata_validators.dart';
import 'package:quizz_app/util/API/api_endpoint.dart';

class ProfileRepository {
  static const _timeout = Duration(seconds: 20);

  Map<String, String> _headers(String token) => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Authorization': 'Bearer $token',
  };

  Uri _uri(String path) => Uri.parse(ApiEndpoint.baseUrl + path);

  Map<String, dynamic> _handle(http.Response res) {
    Map<String, dynamic> json = {};
    try {
      final decoded = jsonDecode(res.body);
      if (decoded is Map<String, dynamic>) json = decoded;
    } catch (_) {}

    if (res.statusCode == 200) return json;

    if (res.statusCode == 422) {
      final err = ServerValidationError.fromJson(json);
      throw ApiException(422, err.general, err.fieldErrors);
    }

    if (res.statusCode == 429) {
      throw ApiException(
        429,
        'Terlalu banyak percobaan. Tunggu sebentar lalu coba lagi.',
      );
    }

    throw ApiException(
      res.statusCode,
      (json['message'] ?? 'Terjadi kesalahan server (${res.statusCode}).')
          .toString(),
    );
  }

  Map<String, dynamic> _user(Map<String, dynamic> json) {
    final user = json['user'];
    if (user is! Map) {
      throw ApiException(500, 'Respons server tidak lengkap. Coba lagi.');
    }
    return Map<String, dynamic>.from(user);
  }

  Future<Map<String, dynamic>> ambil(String token) async {
    final res = await http
        .get(_uri(ApiEndpoint.profile.show), headers: _headers(token))
        .timeout(_timeout);
    return _user(_handle(res));
  }

  Future<Map<String, dynamic>> ubah(
    String token, {
    required String nama,
    required String email,
  }) async {
    final res = await http
        .put(
          _uri(ApiEndpoint.profile.update),
          headers: _headers(token),
          body: jsonEncode({'nama_lengkap': nama, 'email': email}),
        )
        .timeout(_timeout);
    return _user(_handle(res));
  }

  Future<Map<String, dynamic>> uploadFoto(String token, String path) async {
    final req = http.MultipartRequest('POST', _uri(ApiEndpoint.profile.foto))
      ..headers.addAll({
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      })
      ..files.add(await http.MultipartFile.fromPath('foto', path));

    final streamed = await req.send().timeout(const Duration(seconds: 60));
    final res = await http.Response.fromStream(streamed);
    return _user(_handle(res));
  }

  Future<void> gantiPassword(
  String token, {
  required String passwordLama,
  required String passwordBaru,
  required String konfirmasi,
  }) async {
    final res = await http
        .put(
          _uri(ApiEndpoint.profile.password),
          headers: _headers(token),
          body: jsonEncode({
            'password_lama': passwordLama,
            'password': passwordBaru,
            'password_confirmation': konfirmasi,
          }),
        )
        .timeout(_timeout);
    _handle(res);
  }
}
