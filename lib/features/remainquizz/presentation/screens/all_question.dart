import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pengerjaan_controller.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/number_box.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/widgets/app_buttons.dart';

class AllQuestion extends StatelessWidget {
  const AllQuestion({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PengerjaanController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Semua soal',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Ccolors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Ccolors.primary,
        leading: IconButton(
          onPressed: Get.back,
          icon: const Icon(Icons.arrow_back, color: Ccolors.white),
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Ccolors.borderPrimary),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    controller.kuis.judul,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Ccolors.darkprimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${controller.keteranganDurasi} · ${controller.jumlahSoal} soal',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Ccolors.grey),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 18,
                  childAspectRatio: 1.15,
                ),
                itemCount: controller.jumlahSoal,
                itemBuilder: (_, i) => NumberBox(i: i),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: CPrimarybutton(
                text: 'Kumpulkan jawaban',
                onPressed: controller.konfirmasiKumpulkan,
              ),
            ),
          ],
        ),
      ),
    );
  }
}