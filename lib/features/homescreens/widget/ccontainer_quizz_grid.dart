import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/aboutquizz/screens/about_quizz.dart';
import 'package:quizz_app/features/homescreens/controller/beranda_controller.dart';
import 'package:quizz_app/features/homescreens/widget/ccontainer_quiz.dart';
import 'package:quizz_app/features/homescreens/widget/keterangan_daftar.dart';
import 'package:quizz_app/features/remainquizz/domain/exceptions/kuis_tampilan.dart';

class CcontainerQuizzGrid extends StatelessWidget {
  const CcontainerQuizzGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BerandaController>();

    return Obx(() {
      final daftar = controller.daftarKuis;

      if (daftar.isEmpty) {
        if (controller.sedangMemuat.value) {
          return const SizedBox(
            height: 220,
            child: Center(child: CircularProgressIndicator()),
          );
        }
        final galat = controller.pesanGalat.value;
        return KeteranganDaftar(
          tinggi: 220,
          pesan: galat ?? 'Belum ada kuis yang tersedia saat ini.',
          onCobaLagi: galat == null ? null : controller.muat,
        );
      }

      return SizedBox(
        height: 220,
        child: GridView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: daftar.length,
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisSpacing: 20,
            mainAxisExtent: 370,
          ),
          itemBuilder: (context, index) {
            final kuis = daftar[index];
            return CcontainerQuiz(
              gambarUrl: kuis.gambarMapelUrl,
              titleQuizz: kuis.judul,
              author: kuis.teksPenulis,
              minskor: kuis.teksSkorMinimal,
              skorakhir: kuis.teksSkorAkhir,
              status: kuis.labelStatus,
              colorStatus: kuis.warnaStatus,
              onTap: () async {
                await Get.to(() => AboutQuizz(kuis: kuis));
                controller.muat();
              },
            );
          },
        ),
      );
    });
  }
}