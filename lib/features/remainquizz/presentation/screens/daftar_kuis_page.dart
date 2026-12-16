import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/aboutquizz/screens/about_quizz.dart';
import 'package:quizz_app/features/homescreens/widget/ccontainer_quiz.dart';
import 'package:quizz_app/features/remainquizz/domain/exceptions/kuis_tampilan.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/daftar_kuis_controller.dart';
import 'package:quizz_app/util/constans/colors.dart';

class DaftarKuisPage extends StatelessWidget {
  const DaftarKuisPage({super.key, required this.mataPelajaran});

  final String mataPelajaran;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      DaftarKuisController(Get.find<KuisRepository>(), mataPelajaran),
      tag: mataPelajaran,
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Ccolors.primary,
        title: Text(
          mataPelajaran,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Ccolors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          onPressed: Get.back,
          icon: const Icon(Icons.arrow_back, color: Ccolors.white),
        ),
      ),
      body: Obx(() {
        if (controller.sedangMemuat.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final galat = controller.pesanGalat.value;
        final daftar = controller.daftarKuis;

        return RefreshIndicator(
          onRefresh: controller.muat,
          child: galat != null || daftar.isEmpty
              ? ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(24),
                  children: [
                    const SizedBox(height: 80),
                    Text(
                      galat ?? 'Belum ada kuis di mata pelajaran ini.',
                      textAlign: TextAlign.center,
                    ),
                    if (galat != null)
                      TextButton(
                        onPressed: controller.muat,
                        child: const Text('Coba lagi'),
                      ),
                  ],
                )
              : ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  itemCount: daftar.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (_, i) {
                    final kuis = daftar[i];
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
                   } );
                  },
                ),
        );
      }),
    );
  }
}