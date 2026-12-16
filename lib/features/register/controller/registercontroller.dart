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

class RegisterController extends GetxController {
  final _repo = AuthRepository();
  final _box = GetStorage();

  final registerFormKey = GlobalKey<FormState>();
  final email = TextEditingController();
  final password = TextEditingController();
  final passwordConfirmation = TextEditingController();

  final hidePassword = true.obs;
  final hideConfirmation = true.obs;
  final isLoading = false.obs;

  // Pesan error dari server per field, ditampilkan lewat validator.
  final Map<String, String> _serverErrors = {};

  String? serverError(String field) => _serverErrors[field];
  void clearServerError(String field) => _serverErrors.remove(field);

  int? get _biodataId {
    final direct = _box.read('biodata_id');
    if (direct is int) return direct;
    final map = _box.read('biodata');
    if (map is Map && map['id'] is int) return map['id'] as int;
    return null;
  }

  Future<void> register() async {
    if (isLoading.value) return;
    _serverErrors.clear();

    if (!(registerFormKey.currentState?.validate() ?? false)) return;

    final biodataId = _biodataId;
    if (biodataId == null) {
      CLoaders.erorrSnackBar(
        title: 'Biodata belum ada',
        message: 'Selesaikan onboarding dulu sebelum mendaftar.',
      );
      return;
    }

    isLoading.value = true;
    try {
      final result = await _repo.register(
        biodataId: biodataId,
        email: email.text.trim(),
        password: password.text,
        passwordConfirmation: passwordConfirmation.text,
      );

      await _box.write('auth_token', result.token);
      await _box.write('auth_user', result.user);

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
    var adaErrorField = false;

    for (final field in const ['email', 'password']) {
      final msg = _pertama(e.fieldErrors[field]);
      if (msg != null) {
        _serverErrors[field] = msg;
        adaErrorField = true;
      }
    }

    if (adaErrorField) {
      registerFormKey.currentState?.validate(); // tampilkan di bawah field
    }

    // biodata_id tidak punya field di layar, jadi tampil sebagai snackbar.
    final biodataMsg = _pertama(e.fieldErrors['biodata_id']);
    if (biodataMsg != null) {
      _snack(biodataMsg);
    } else if (!adaErrorField) {
      _snack(e.displayMessage);
    }
  }

  String? _pertama(dynamic v) {
    if (v is List && v.isNotEmpty) return v.first.toString();
    if (v is String && v.isNotEmpty) return v;
    return null;
  }

  void _snack(String message) =>
      CLoaders.erorrSnackBar(title: 'Gagal mendaftar', message: message);

  @override
  void onClose() {
    email.dispose();
    password.dispose();
    passwordConfirmation.dispose();
    super.onClose();
  }
}