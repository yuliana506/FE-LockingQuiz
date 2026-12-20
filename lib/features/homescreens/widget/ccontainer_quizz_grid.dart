import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/aboutquizz/screens/about_quizz.dart';
import 'package:quizz_app/features/homescreens/controller/beranda_controller.dart';
import 'package:quizz_app/features/homescreens/widget/ccontainer_quiz.dart';
import 'package:quizz_app/features/homescreens/widget/keterangan_daftar.dart';
import 'package:quizz_app/features/remainquizz/domain/exceptions/kuis_tampilan.dart';

class CcontainerQuizzGrid extends StatelessWidget {
  const CcontainerQuizzGrid({super.key});

  static const double _tinggiDaftar = 240;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BerandaController>();

    // Kartu selebar 85% layar, dibatasi 280 sampai 370, supaya muat di layar kecil.
    final lebarKartu = (MediaQuery.sizeOf(context).width * 0.85).clamp(
      280.0,
      370.0,
    );

    return Obx(() {
      final daftar = controller.daftarKuis;

      if (daftar.isEmpty) {
        if (controller.sedangMemuat.value) {
          return const SizedBox(
            height: _tinggiDaftar,
            child: Center(child: CircularProgressIndicator()),
          );
        }
        final galat = controller.pesanGalat.value;
        return KeteranganDaftar(
          tinggi: _tinggiDaftar,
          pesan: galat ?? 'Belum ada kuis yang tersedia saat ini.',
          onCobaLagi: galat == null ? null : controller.muat,
        );
      }

      return SizedBox(
        height: _tinggiDaftar,
        child: GridView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: daftar.length,
          padding: const EdgeInsets.symmetric(horizontal: 4),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisSpacing: 20,
            mainAxisExtent: lebarKartu,
          ),
          itemBuilder: (context, index) {
            final kuis = daftar[index];
            return Align(
              alignment: Alignment.topCenter,
              child: CcontainerQuiz(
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
              ),
            );
          },
        ),
      );
    });
  }
}