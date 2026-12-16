import 'package:flutter/material.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/hasi_kuis.dart';
import 'package:quizz_app/util/constans/colors.dart';

extension SoalPembahasanTampilan on SoalPembahasan {
  bool get tidakDijawab => soal.idPilihanTerpilih == null;

  /// Hijau bila benar; merah bila salah atau tidak dijawab.
  Color get warnaStatus => jawabanBenar ? Ccolors.succes : Ccolors.error;
}