import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pengerjaan_controller.dart';
import 'package:quizz_app/util/constans/colors.dart';

class QuizzAppbar extends StatelessWidget implements PreferredSizeWidget {
  const QuizzAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PengerjaanController>();

    return AppBar(
      backgroundColor: Ccolors.primary,
      centerTitle: false,
      titleSpacing: 0,
      leading: IconButton(
        onPressed: controller.konfirmasiKeluar,
        icon: const Icon(Icons.arrow_back, color: Ccolors.white),
      ),
      title: Obx(() {
        final sisa = controller.sisaWaktu.value;
        if (sisa == null) {
          return const Text(
            'Tanpa batas waktu',
            style: TextStyle(color: Ccolors.white, fontSize: 14),
          );
        }

        String duaDigit(int n) => n.toString().padLeft(2, '0');
        final bagian = [
          duaDigit(sisa.inHours),
          duaDigit(sisa.inMinutes % 60),
          duaDigit(sisa.inSeconds % 60),
        ];

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < bagian.length; i++) ...[
              if (i > 0) const Text(':', style: TextStyle(color: Ccolors.white)),
              Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Ccolors.darkprimary,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  bagian[i],
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Ccolors.white),
                ),
              ),
            ],
          ],
        );
      }),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Obx(
            () => FilledButton(
              onPressed: controller.sedangMengumpulkan.value
                  ? null
                  : controller.konfirmasiKumpulkan,
              style: FilledButton.styleFrom(
                backgroundColor: Ccolors.secondary,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Kumpulkan jawaban',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}