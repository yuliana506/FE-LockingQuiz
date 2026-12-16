import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:quizz_app/common/widgets/loader/loaders.dart';
import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart'
    show ApiException;
import 'package:quizz_app/features/profile/repository/profile_repository.dart';
import 'package:quizz_app/util/auth/auth_session.dart';

class ProfileController extends GetxController {
  final _repo = ProfileRepository();
  final _box = GetStorage();

  /// Isi `auth_user` (user + siswa). Dibaca UI lewat getter di bawah.
  final user = Rx<Map<String, dynamic>>({});

  final isSaving = false.obs;

  final editFormKey = GlobalKey<FormState>();
  final namaC = TextEditingController();
  final emailC = TextEditingController();

  final isUploadingFoto = false.obs;
  final _picker = ImagePicker();

  final Map<String, String> _serverErrors = {};

  String? serverError(String field) => _serverErrors[field];
  void clearServerError(String field) => _serverErrors.remove(field);
  String? get fotoUrl {
    final v = user.value['foto_url'];
    return (v is String && v.isNotEmpty) ? v : null;
  }

  Map get _siswa {
    final s = user.value['siswa'];
    return s is Map ? s : const {};
  }

  String _teks(dynamic v) =>
      (v == null || v.toString().isEmpty) ? '-' : v.toString();

  String get nama => _teks(_siswa['nama_lengkap'] ?? user.value['name']);
  String get nis => _teks(_siswa['nis']);
  String get kelas => _teks(_siswa['kelas']);
  String get email => _teks(user.value['email']);

  static String? validasiNama(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return 'Nama wajib diisi.';
    if (s.length < 2) return 'Nama minimal 2 karakter.';
    if (s.length > 150) return 'Nama maksimal 150 karakter.';
    return null;
  }

  @override
  void onInit() {
    super.onInit();
    _muatLokal();
    refreshDariServer();
  }

  void _muatLokal() {
    final raw = _box.read('auth_user');
    if (raw is Map) user.value = Map<String, dynamic>.from(raw);
  }

  /// Ambil data terbaru diam-diam. Gagal jaringan diabaikan, data lokal tetap tampil.
  Future<void> refreshDariServer() async {
    final token = AuthSession.token;
    if (token == null) return;
    try {
      final data = await _repo.ambil(token);
      await AuthSession.save(token, data);
      user.value = data;
    } on ApiException catch (e) {
      if (e.statusCode == 401) await AuthSession.logout();
    } catch (_) {}
  }

  /// Dipanggil sebelum layar edit dibuka.
  void siapkanForm() {
    _serverErrors.clear();
    namaC.text = (_siswa['nama_lengkap'] ?? user.value['name'] ?? '')
        .toString();
    emailC.text = (user.value['email'] ?? '').toString();
  }

  Future<void> simpan() async {
    if (isSaving.value) return;
    _serverErrors.clear();

    if (!(editFormKey.currentState?.validate() ?? false)) return;

    final token = AuthSession.token;
    if (token == null) {
      await AuthSession.logout();
      return;
    }

    isSaving.value = true;
    try {
      final data = await _repo.ubah(
        token,
        nama: namaC.text.trim(),
        email: emailC.text.trim().toLowerCase(),
      );

      await AuthSession.save(token, data);
      user.value = data;

      Get.back();
      CLoaders.successSnackBar(
        title: 'Berhasil',
        message: 'Profil berhasil diperbarui.',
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
      isSaving.value = false;
    }
  }

  void _tampilkanError(ApiException e) {
    var adaErrorField = false;
    for (final field in const ['nama_lengkap', 'email']) {
      final msg = e.fieldErrors[field];
      if (msg != null && msg.isNotEmpty) {
        _serverErrors[field] = msg;
        adaErrorField = true;
      }
    }
    if (adaErrorField) {
      editFormKey.currentState?.validate();
    } else {
      _snack(e.displayMessage);
    }
  }

  Future<void> gantiFoto() async {
    if (isUploadingFoto.value) return;

    final picked = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    if (picked == null) return;

    final token = AuthSession.token;
    if (token == null) {
      await AuthSession.logout();
      return;
    }

    isUploadingFoto.value = true;
    try {
      final data = await _repo.uploadFoto(token, picked.path);
      await AuthSession.save(token, data);
      user.value = data;
      CLoaders.successSnackBar(
        title: 'Berhasil',
        message: 'Foto profil diperbarui.',
      );
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        await AuthSession.logout();
      } else {
        CLoaders.erorrSnackBar(
          title: 'Gagal mengunggah',
          message: e.displayMessage,
        );
      }
    } on TimeoutException {
      CLoaders.erorrSnackBar(
        title: 'Gagal mengunggah',
        message: 'Server terlalu lama merespons. Coba lagi.',
      );
    } on SocketException {
      CLoaders.erorrSnackBar(
        title: 'Gagal mengunggah',
        message: 'Tidak ada koneksi ke server. Periksa jaringanmu.',
      );
    } catch (_) {
      CLoaders.erorrSnackBar(
        title: 'Gagal mengunggah',
        message: 'Terjadi kesalahan. Coba lagi.',
      );
    } finally {
      isUploadingFoto.value = false;
    }
  }

  void _snack(String message) =>
      CLoaders.erorrSnackBar(title: 'Gagal menyimpan', message: message);

  @override
  void onClose() {
    namaC.dispose();
    emailC.dispose();
    super.onClose();
  }
}
