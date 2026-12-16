import 'dart:async';
import 'dart:io';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quizz_app/bottom_navigation.dart';
import 'package:quizz_app/common/widgets/loader/loaders.dart';
import 'package:quizz_app/features/login/screens/login_screens.dart';
import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart'
    show ApiException;
import 'package:quizz_app/features/register/repository/auth_repository.dart';
import 'package:quizz_app/features/wellcome/screens/wellcome_screens.dart';
import 'package:quizz_app/util/auth/auth_token.dart';

class StartupRouter {
  StartupRouter._();

  static final _box = GetStorage();

  /// Dipanggil splash setelah animasinya selesai.
  static Future<void> goNext() async {
    final token = AuthSession.token;

    // Belum pernah login: onboarding kalau belum selesai, kalau sudah ke login.
    if (token == null) {
      final done = _box.read('isOnBoardingDone') == true;
      Get.offAll(() => done ? const LoginScreens() : const WellcomeScreens());
      return;
    }

    try {
      final user = await AuthRepository()
          .me(token)
          .timeout(const Duration(seconds: 8));
      await _box.write('auth_user', user);
      Get.offAll(() => const BottomNavigation());
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        // token sudah tidak berlaku
        await AuthSession.clear();
        Get.offAll(() => const LoginScreens());
      } else if (e.statusCode == 403) {
        // akun diblokir
        await AuthSession.clear();
        Get.offAll(() => const LoginScreens());
        CLoaders.erorrSnackBar(title: 'Akun diblokir', message: e.displayMessage);
      } else {
        _masukDenganDataLokal(); // server error 5xx
      }
    } on TimeoutException {
      _masukDenganDataLokal();
    } on SocketException {
      _masukDenganDataLokal();
    } catch (_) {
      _masukDenganDataLokal();
    }
  }

  static void _masukDenganDataLokal() {
    if (_box.read('auth_user') is Map) {
      Get.offAll(() => const BottomNavigation());
    } else {
      Get.offAll(() => const LoginScreens());
    }
  }
}