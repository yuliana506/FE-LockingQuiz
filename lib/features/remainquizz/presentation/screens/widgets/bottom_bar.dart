import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pengerjaan_controller.dart';
import 'package:quizz_app/util/widgets/app_buttons.dart';
import 'package:quizz_app/util/widgets/secondary_button.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PengerjaanController>();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Obx(
        () => Row(
          children: [
            Expanded(
              child: CsecondaryButton(
                text: 'Sebelumnya',
                onPressed: controller.soalPertama ? null : controller.soalSebelumnya,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: CPrimarybutton(
                text: controller.soalTerakhir ? 'Selesai' : 'Berikutnya',
                onPressed: controller.soalTerakhir
                    ? controller.konfirmasiKumpulkan
                    : controller.soalBerikutnya,
              ),
            ),
          ],
        ),
      ),
    );
  }
}