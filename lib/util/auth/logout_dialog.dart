import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/util/auth/auth_token.dart';

Future<void> konfirmasiLogout() async {
  final yakin = await Get.dialog<bool>(
    AlertDialog(
      title: const Text('Keluar dari akun?'),
      content: const Text('Kamu perlu login lagi untuk memakai aplikasi.'),
      actions: [
        TextButton(
          onPressed: () => Get.back(result: false),
          child: const Text('Batal'),
        ),
        TextButton(
          onPressed: () => Get.back(result: true),
          child: const Text('Keluar'),
        ),
      ],
    ),
  );
  if (yakin != true) return;

  Get.dialog(
    const Center(child: CircularProgressIndicator()),
    barrierDismissible: false,
  );
  await AuthSession.logout(); // diakhiri Get.offAll, dialog ikut tertutup
}