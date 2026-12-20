import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart'
    show ApiException;
import 'package:quizz_app/features/onboarding/validator/biodata_validators.dart';
import 'package:quizz_app/util/API/api_endpoint.dart';

class AuthResult {
  AuthResult({required this.token, required this.user});

  final String token;
  final Map<String, dynamic> user;
}

class AuthRepository {
  static const _timeout = Duration(seconds: 20);

  final Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Map<String, String> _authHeaders(String token) => {
    ..._headers,
    'Authorization': 'Bearer $token',
  };

  Uri _uri(String path) => Uri.parse(ApiEndpoint.baseUrl + path);

  Map<String, dynamic> _handle(http.Response res) {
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

  AuthResult _toResult(Map<String, dynamic> json) {
    final token = json['token'];
    final user = json['user'];
    if (token is! String || user is! Map) {
      throw ApiException(500, 'Respons server tidak lengkap. Coba lagi.');
    }
    return AuthResult(token: token, user: Map<String, dynamic>.from(user));
  }

  Future<AuthResult> register({
    required int biodataId,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    final res = await http
        .post(
          _uri(ApiEndpoint.auth.register),
          headers: _headers,
          body: jsonEncode({
            'biodata_id': biodataId,
            'email': email,
            'password': password,
            'password_confirmation': passwordConfirmation,
          }),
        )
        .timeout(_timeout);

    return _toResult(_handle(res));
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    final res = await http
        .post(
          _uri(ApiEndpoint.auth.login),
          headers: _headers,
          body: jsonEncode({'email': email, 'password': password}),
        )
        .timeout(_timeout);

    return _toResult(_handle(res));
  }

  /// Ambil data akun dari token yang tersimpan. 401 berarti token sudah tidak berlaku.
  Future<Map<String, dynamic>> me(String token) async {
    final res = await http
        .get(_uri(ApiEndpoint.auth.me), headers: _authHeaders(token))
        .timeout(_timeout);

    final json = _handle(res);
    final user = json['user'];
    if (user is! Map) {
      throw ApiException(500, 'Respons server tidak lengkap. Coba lagi.');
    }
    return Map<String, dynamic>.from(user);
  }

  Future<void> logout(String token) async {
    final res = await http
        .post(_uri(ApiEndpoint.auth.logout), headers: _authHeaders(token))
        .timeout(_timeout);
    _handle(res);
  }

  Future<void> _kirimTanpaToken(String path, Map<String, dynamic> isi) async {
    final res = await http
        .post(_uri(path), headers: _headers, body: jsonEncode(isi))
        .timeout(_timeout);
    _handle(res);
  }

  Future<void> kirimKodeOtp(String email) =>
      _kirimTanpaToken(ApiEndpoint.auth.forgotPassword, {'email': email});

  Future<void> kirimUlangOtp(String email) =>
      _kirimTanpaToken(ApiEndpoint.auth.resendOtp, {'email': email});

  Future<void> verifikasiOtp({required String email, required String otp}) =>
      _kirimTanpaToken(ApiEndpoint.auth.verifyOtp, {
        'email': email,
        'otp': otp,
      });

  Future<void> aturPasswordBaru({
    required String email,
    required String otp,
    required String password,
    required String passwordConfirmation,
  }) => _kirimTanpaToken(ApiEndpoint.auth.resetPassword, {
    'email': email,
    'otp': otp,
    'password': password,
    'password_confirmation': passwordConfirmation,
  });
}
