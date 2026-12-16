import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pembahasan_controller.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/semua_soal_pembahasan_page.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/pembahasan_tampilan.dart';
import 'package:quizz_app/util/constans/colors.dart';

class PembahasanNumberBar extends StatelessWidget {
  const PembahasanNumberBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PembahasanController>();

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
                final warna = controller.daftarSoal[i].warnaStatus;

                return GestureDetector(
                  onTap: () => controller.pindahKeSoal(i),
                  child: Container(
                    width: 41,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: aktif ? warna : warna.withOpacity(0.12),
                      border: Border.all(color: warna),
                    ),
                    child: Text(
                      '${i + 1}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: aktif ? Ccolors.white : warna,
                        fontWeight: aktif ? FontWeight.bold : FontWeight.normal,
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
            onPressed: () => Get.to(() => const SemuaSoalPembahasanPage()),
          ),
        ],
      ),
    );
  }
}