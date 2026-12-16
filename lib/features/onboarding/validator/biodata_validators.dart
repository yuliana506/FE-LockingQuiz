/// Validator sisi klien untuk alur biodata (onboarding).
/// Aturannya disamakan dengan BiodataController di Laravel.
class BiodataValidators {
  BiodataValidators._();

  // Laravel: required|string|min:2|max:150
  static String? namaLengkap(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Nama lengkap wajib diisi.';
    if (v.length < 2) return 'Nama lengkap minimal 2 karakter.';
    if (v.length > 150) return 'Nama lengkap maksimal 150 karakter.';
    return null;
  }

  // Laravel: required|string|regex:/^[0-9]{4,20}$/ (+ unique, dicek server)
  static String? nis(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'NIS/NISN wajib diisi.';
    if (!RegExp(r'^[0-9]{4,20}$').hasMatch(v)) {
      return 'NIS/NISN hanya boleh angka, 4 sampai 20 digit.';
    }
    return null;
  }

  // Laravel: required|integer|exists (pilihan dari daftar, bukan teks bebas)
  static String? jurusan(int? id) =>
      id == null ? 'Pilih jurusan terlebih dahulu.' : null;

  static String? tingkat(int? id) =>
      id == null ? 'Pilih tingkat kelas terlebih dahulu.' : null;

  static String? kelas(int? id) =>
      id == null ? 'Pilih kelas terlebih dahulu.' : null;
}

/// Membaca response error 422 dari Laravel.
///
/// Format Laravel:
///   {"message": "...", "errors": {"nis": ["pesan 1", "pesan 2"]}}
/// Beberapa endpoint (misalnya GET /biodata/{id}/kelas) hanya mengirim
/// "message" tanpa "errors", jadi keduanya ditangani.
class ServerValidationError {
  final String message;
  final Map<String, String> fieldErrors;

  const ServerValidationError(this.message, this.fieldErrors);

  factory ServerValidationError.fromJson(Map<String, dynamic> json) {
    final fields = <String, String>{};
    final errors = json['errors'];
    if (errors is Map) {
      errors.forEach((key, value) {
        if (value is List && value.isNotEmpty) {
          fields[key.toString()] = value.first.toString();
        } else if (value is String) {
          fields[key.toString()] = value;
        }
      });
    }
    return ServerValidationError(
      (json['message'] ?? 'Terjadi kesalahan.').toString(),
      fields,
    );
  }

  /// Pesan untuk satu field, atau pesan umum bila tidak ada.
  /// Error "langkah" (urutan langkah belum terpenuhi) ditampilkan sebagai
  /// pesan umum karena bukan milik satu input.
  String? forField(String field) => fieldErrors[field];

  String get general => fieldErrors['langkah'] ?? message;
}