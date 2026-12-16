import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quizz_app/bottom_navigation.dart';
import 'package:quizz_app/common/widgets/loader/loaders.dart';
import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart'
    show ApiException;
import 'package:quizz_app/features/register/repository/auth_repository.dart';
import 'package:quizz_app/util/auth/auth_token.dart';

class LoginController extends GetxController {
  final _repo = AuthRepository();
  final _box = GetStorage();

  static const _rememberKey = 'remember_email';

  final loginFormKey = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();

  final hidePassword = true.obs;
  final rememberMe = false.obs;
  final isLoading = false.obs;

  final Map<String, String> _serverErrors = {};

  String? serverError(String field) => _serverErrors[field];
  void clearServerError(String field) => _serverErrors.remove(field);

  @override
  void onInit() {
    super.onInit();
    // "Ingat saya" hanya menyimpan email, tidak pernah password.
    final saved = _box.read(_rememberKey);
    if (saved is String && saved.isNotEmpty) {
      email.text = saved;
      rememberMe.value = true;
    }
  }

  Future<void> login() async {
    if (isLoading.value) return;
    _serverErrors.clear();

    if (!(loginFormKey.currentState?.validate() ?? false)) return;

    isLoading.value = true;
    try {
      final emailBersih = email.text.trim().toLowerCase();

      final result = await _repo.login(
        email: emailBersih,
        password: password.text,
      );

      await AuthSession.save(result.token, result.user);

      if (rememberMe.value) {
        await _box.write(_rememberKey, emailBersih);
      } else {
        await _box.remove(_rememberKey);
      }

      // Akun sudah ada di server, jadi onboarding tidak perlu diulang
      // (misalnya login di HP baru).
      await _box.write('isOnBoardingDone', true);

      Get.offAll(() => const BottomNavigation());
    } on ApiException catch (e) {
      _tampilkanError(e);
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
    final msg = e.fieldErrors['email'];
    if (msg != null && msg.isNotEmpty) {
      // "Email atau password salah" dll. tampil di bawah field email
      _serverErrors['email'] = msg;
      loginFormKey.currentState?.validate();
    } else {
      _snack(e.displayMessage);
    }
  }

  void _snack(String message) =>
      CLoaders.erorrSnackBar(title: 'Gagal masuk', message: message);

  @override
  void onClose() {
    email.dispose();
    password.dispose();
    super.onClose();
  }
}