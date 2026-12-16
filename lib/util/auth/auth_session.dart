import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:quizz_app/features/register/repository/auth_repository.dart';
import 'package:quizz_app/features/wellcome/screens/wellcome_screens.dart';

class AuthSession {
  AuthSession._();

  static final _box = GetStorage();
  static const _tokenKey = 'auth_token';
  static const _userKey = 'auth_user';

  static String? get token {
    final t = _box.read(_tokenKey);
    return (t is String && t.isNotEmpty) ? t : null;
  }

  static bool get isLoggedIn => token != null;

  static Future<void> save(String token, Map<String, dynamic> user) async {
    await _box.write(_tokenKey, token);
    await _box.write(_userKey, user);
  }

  static Future<void> clear() async {
    await _box.remove(_tokenKey);
    await _box.remove(_userKey);
  }

  /// Logout: beri tahu server (kalau gagal tidak masalah), bersihkan data lokal,
  /// lalu kembali ke Welcome.
  static Future<void> logout() async {
    final t = token;
    if (t != null) {
      try {
        await AuthRepository().logout(t).timeout(const Duration(seconds: 5));
      } catch (_) {
        // offline atau token sudah mati: tetap logout lokal
      }
    }
    await clear();
    await _box.remove('biodata_id');
    await _box.remove('biodata');
    await _box.remove('isOnBoardingDone'); // supaya welcome menawarkan onboarding lagi
    Get.offAll(() => const WellcomeScreens());
  }
}