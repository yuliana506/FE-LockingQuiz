import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/hasi_kuis.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/stat.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/lottie_string.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  /// Kembali ke halaman paling awal (beranda).
  void _keBeranda() => Get.until((route) => route.isFirst);

  @override
  Widget build(BuildContext context) {
    final hasil = Get.arguments as HasilKuis;

    final pesan = hasil.nilai == 100
        ? 'Selamat, kamu lolos dengan nilai sempurna!'
        : hasil.lulus
        ? 'Selamat, kamu berhasil lolos!'
        : 'Maaf, kamu belum lolos. Kamu bisa mengulang selama jadwal kuis masih dibuka.';
    final menit = (hasil.lamaPengerjaan.inSeconds / 60).ceil();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _keBeranda();
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Ccolors.primary,
          title: Text(
            'Hasil',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Ccolors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            onPressed: _keBeranda,
            icon: const Icon(Icons.arrow_back, color: Ccolors.white),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 49),
                Lottie.asset(
                  hasil.lulus ? Clottie.lottieSuccess : Clottie.lottieSad,
                  width: 150,
                  height: 150,
                  repeat: true,
                ),
                const SizedBox(height: 16),
                Text(
                  '${hasil.nilai}/100',
                  style: Theme.of(context).textTheme.headlineSmall
                      ?.copyWith(color: Ccolors.darkprimary),
                ),
                Text(
                  hasil.lulus ? 'LOLOS' : 'REMIDI',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: hasil.lulus ? Ccolors.succes : Ccolors.error,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  pesan,
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Ccolors.grey),
                ),
                const SizedBox(height: 40),
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: Ccolors.primary,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Stat(
                        icon: Icons.access_time_filled,
                        label: 'waktu kerja',
                        value: '$menit menit',
                      ),
                      Stat(
                        icon: Icons.check,
                        label: 'benar',
                        value: '${hasil.jumlahBenar} soal',
                      ),
                      Stat(
                        icon: Icons.close,
                        label: 'salah',
                        value: '${hasil.jumlahSalah} soal',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}