import 'package:flutter/material.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/util/constans/colors.dart';

/// Teks dan warna untuk menampilkan [Kuis] di kartu dan halaman detail.
extension KuisTampilan on Kuis {
  String get labelStatus {
    if (sedangDikerjakan) return 'Lanjutkan';
    if (sudahLulus) return 'Lolos';
    if (perluRemidi) return 'Remidi';
    return 'Belum dikerjakan';
  }

  Color get warnaStatus {
    if (sedangDikerjakan) return Ccolors.primary;
    if (sudahLulus) return Ccolors.succes;
    if (perluRemidi) return Ccolors.error;
    return Ccolors.grey;
  }

  String get teksPenulis => namaGuru == null ? '' : 'Oleh: $namaGuru';

  String get teksSkorMinimal => 'minimal skor: $nilaiKelulusan';

  String get teksSkorAkhir {
    final nilai = percobaanTerakhir?.nilai;
    return nilai == null ? 'belum ada skor' : 'skor akhir : $nilai/100';
  }

  /// Urutan di daftar aktivitas: yang perlu perhatian lebih dulu.
  int get urutanTampil {
    if (sedangDikerjakan) return 0;
    if (perluRemidi) return 1;
    if (sudahLulus) return 3;
    return 2;
  }
}