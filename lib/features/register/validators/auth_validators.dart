class AuthValidators {
  static final _emailRegex = RegExp(r'^[\w.+\-]+@[\w\-]+(\.[\w\-]+)+$');

  static String? email(String? value) {
    final s = value?.trim() ?? '';
    if (s.isEmpty) return 'Email wajib diisi.';
    if (s.length > 255) return 'Email maksimal 255 karakter.';
    if (!_emailRegex.hasMatch(s)) return 'Format email tidak valid.';
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password wajib diisi.';
    if (value.length < 8) return 'Password minimal 8 karakter.';
    return null;
  }

  static String? konfirmasiPassword(String? value, String password) {
    if (value == null || value.isEmpty)
      return 'Konfirmasi password wajib diisi.';
    if (value != password) return 'Konfirmasi password tidak cocok.';
    return null;
  }

  static String? passwordLogin(String? value) =>
      (value == null || value.isEmpty) ? 'Password wajib diisi.' : null;
}
