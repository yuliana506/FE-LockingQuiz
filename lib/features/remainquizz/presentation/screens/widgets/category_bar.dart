import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pengerjaan_controller.dart';
import 'package:quizz_app/util/constans/colors.dart';

class CategoryBar extends StatelessWidget {
  const CategoryBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PengerjaanController>();

    return Container(
      padding: const EdgeInsets.only(left: 16, right: 4),
      decoration: BoxDecoration(
        color: Ccolors.grey.withOpacity(0.2),
        border: Border.all(color: Ccolors.borderPrimary),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              controller.kuis.mataPelajaran,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Ccolors.darkGrey),
            ),
          ),
          Obx(() {
            final ditandai = controller.tandai.contains(
              controller.indeksSoal.value,
            );
            return IconButton(
              tooltip: 'Tandai ragu-ragu',
              icon: Icon(
                ditandai ? Icons.bookmark : Icons.bookmark_border,
                color: ditandai
                    ? Ccolors.secondary
                    : Ccolors.darkGrey.withOpacity(0.7),
              ),
              onPressed: controller.tandaiRaguRagu,
            );
          }),
        ],
      ),
    );
  }
}