import 'dart:async';
import 'dart:io';

import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart'
    show ApiException;

/// Mengubah exception menjadi pesan untuk pengguna.
String pesanGalatDari(Object galat) {
  if (galat is ApiException) return galat.displayMessage;
  if (galat is TimeoutException) {
    return 'Server terlalu lama merespons. Coba lagi.';
  }
  if (galat is SocketException) {
    return 'Tidak ada koneksi ke server. Periksa jaringanmu.';
  }
  return 'Terjadi kesalahan. Coba lagi.';
}