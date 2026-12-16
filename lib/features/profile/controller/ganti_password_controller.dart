import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/common/widgets/loader/loaders.dart';
import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart'
    show ApiException;
import 'package:quizz_app/features/profile/repository/profile_repository.dart';
import 'package:quizz_app/util/auth/auth_session.dart';

class GantiPasswordController extends GetxController {
  final _repo = ProfileRepository();

  final formKey = GlobalKey<FormState>();
  final lama = TextEditingController();
  final baru = TextEditingController();
  final konfirmasi = TextEditingController();

  final hideLama = true.obs;
  final hideBaru = true.obs;
  final hideKonfirmasi = true.obs;
  final isLoading = false.obs;

  final Map<String, String> _serverErrors = {};

  String? serverError(String field) => _serverErrors[field];
  void clearServerError(String field) => _serverErrors.remove(field);

  Future<void> simpan() async {
    if (isLoading.value) return;
    _serverErrors.clear();

    if (!(formKey.currentState?.validate() ?? false)) return;

    final token = AuthSession.token;
    if (token == null) {
      await AuthSession.logout();
      return;
    }

    isLoading.value = true;
    try {
      await _repo.gantiPassword(
        token,
        passwordLama: lama.text,
        passwordBaru: baru.text,
        konfirmasi: konfirmasi.text,
      );

      Get.back();
      CLoaders.successSnackBar(
        title: 'Berhasil',
        message: 'Password berhasil diganti.',
      );
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        await AuthSession.logout();
      } else {
        _tampilkanError(e);
      }
    } on TimeoutException {
      _snack('Server terlalu lama merespons. Coba lagi.');
    } on SocketException {
      _snack('Tidak ada koneksi ke server. Periksa jaringanmu.');
    } catch (_) {
      _snack('Terjadi kesalahan. Coba lagi.');
    } finally {
      isLoading.value = false;
    }
  }

  void _tampilkanError(ApiException e) {
    var adaErrorField = false;
    for (final field in const ['password_lama', 'password']) {
      final msg = e.fieldErrors[field];
      if (msg != null && msg.isNotEmpty) {
        _serverErrors[field] = msg;
        adaErrorField = true;
      }
    }
    if (adaErrorField) {
      formKey.currentState?.validate();
    } else {
      _snack(e.displayMessage);
    }
  }

  void _snack(String message) =>
      CLoaders.erorrSnackBar(title: 'Gagal mengganti password', message: message);

  @override
  void onClose() {
    lama.dispose();
    baru.dispose();
    konfirmasi.dispose();
    super.onClose();
  }
}