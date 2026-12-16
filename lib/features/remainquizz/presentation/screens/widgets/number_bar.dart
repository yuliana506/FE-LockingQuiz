import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pengerjaan_controller.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/routes/app_routes.dart';

class NumberBar extends StatelessWidget {
  const NumberBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PengerjaanController>();

    return SizedBox(
      height: 55,
      child: Row(
        children: [
          Expanded(
            child: ListView.separated(
              controller: controller.pengguliranNomor,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
              itemCount: controller.jumlahSoal,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => Obx(() {
                final aktif = controller.indeksSoal.value == i;

                return GestureDetector(
                  onTap: () => controller.pindahKeSoal(i),
                  child: Container(
                    width: 41,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: aktif ? Ccolors.primary : Ccolors.white,
                      border: Border.all(
                        color: aktif ? Ccolors.primary : Ccolors.grey,
                      ),
                    ),
                    child: Text(
                      '${i + 1}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: aktif ? Ccolors.white : Ccolors.grey,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          IconButton(
            tooltip: 'Semua soal',
            color: Ccolors.darkprimary,
            icon: const Icon(Icons.grid_view_rounded),
            onPressed: () => Get.toNamed(Routes.allQuestions),
          ),
        ],
      ),
    );
  }
}