import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pengerjaan_controller.dart';
import 'package:quizz_app/util/constans/colors.dart';

class NumberBox extends StatelessWidget {
  const NumberBox({super.key, required this.i});

  /// Indeks soal (dimulai dari 0).
  final int i;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PengerjaanController>();

    return Obx(() {
      final terjawab = controller.jawaban[i] != null;
      final ditandai = controller.tandai.contains(i);

      return InkWell(
        onTap: () {
          Get.back();
          controller.pindahKeSoal(i);
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: terjawab ? Ccolors.darkprimary : Ccolors.white,
                border: Border.all(color: Ccolors.darkprimary, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${i + 1}',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: terjawab ? Ccolors.white : Ccolors.darkprimary,
                ),
              ),
            ),
            if (ditandai)
              const Positioned(
                top: -3,
                right: 4,
                child: Icon(Icons.bookmark, color: Ccolors.secondary, size: 20),
              ),
          ],
        ),
      );
    });
  }
}