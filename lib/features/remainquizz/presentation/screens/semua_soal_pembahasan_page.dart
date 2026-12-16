import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pembahasan_controller.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/pembahasan_tampilan.dart';
import 'package:quizz_app/util/constans/colors.dart';

class SemuaSoalPembahasanPage extends StatelessWidget {
  const SemuaSoalPembahasanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PembahasanController>();
    final tema = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Ccolors.primary,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back, color: Ccolors.white),
        ),
        title: Text(
          'Semua Soal',
          style: tema.bodyLarge?.copyWith(
            color: Ccolors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Ccolors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Ccolors.borderPrimary),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.kuis.judul,
                    style: tema.titleMedium?.copyWith(
                      color: Ccolors.darkprimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.timer_outlined,
                          size: 18, color: Ccolors.darkGrey),
                      const SizedBox(width: 6),
                      Text(
                        controller.keteranganDurasi,
                        style: tema.bodyMedium?.copyWith(color: Ccolors.darkGrey),
                      ),
                      const SizedBox(width: 20),
                      const Icon(Icons.quiz_outlined,
                          size: 18, color: Ccolors.darkGrey),
                      const SizedBox(width: 6),
                      Text(
                        '${controller.jumlahSoal} soal',
                        style: tema.bodyMedium?.copyWith(color: Ccolors.darkGrey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _Legenda(warna: Ccolors.succes, teks: 'Benar'),
                  const SizedBox(width: 16),
                  _Legenda(warna: Ccolors.error, teks: 'Salah / tidak dijawab'),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                ),
                itemCount: controller.jumlahSoal,
                itemBuilder: (_, i) => Material(
                  color: controller.daftarSoal[i].warnaStatus,
                  borderRadius: BorderRadius.circular(8),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      Get.back();
                      controller.pindahKeSoal(i);
                    },
                    child: Center(
                      child: Text(
                        '${i + 1}',
                        style: tema.bodyLarge?.copyWith(
                          color: Ccolors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Legenda extends StatelessWidget {
  const _Legenda({required this.warna, required this.teks});

  final Color warna;
  final String teks;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: warna, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(teks, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}