import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/cardialog/custom_dialog_widgets.dart';
import 'package:quizz_app/features/examsetup/screens/exam_setup_screens.dart';
import 'package:quizz_app/features/pelanggaran/screens/pelanggaran_screens.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pengerjaan_controller.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/bottom_bar.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/category_bar.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/number_bar.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/question_area.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/quiz_appbar.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/widgets/app_buttons.dart';

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PengerjaanController>();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) controller.konfirmasiKeluar();
      },
      child: Obx(() {
        if (controller.peringatan.value != null) {
          return switch (controller.tingkat.value) {
            TingkatPeringatan.memeriksa => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
            TingkatPeringatan.teguran => const Scaffold(
              backgroundColor: Colors.black87,
              body: Center(child: CustomDialogWidgets()),
            ),
            TingkatPeringatan.terakhir => const PelanggaranScreens(),
          };
        }

        final galat = controller.pesanGalat.value;
        if (galat != null) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Ccolors.primary,
              leading: IconButton(
                onPressed: Get.back,
                icon: const Icon(Icons.arrow_back, color: Ccolors.white),
              ),
            ),
            body: Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(galat, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    CPrimarybutton(
                      text: 'Coba lagi',
                      onPressed: controller.muatSoal,
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        // Peraturan tampil selama memuat dan sampai layar disematkan.
        final memuat = controller.sedangMemuat.value;
        final dipin = controller.layarDipin.value;
        if (memuat || !dipin) {
          final kuis = controller.kuis;
          return ExamSetupScreens(
            judulKuis: '${kuis.judul} · ${kuis.mataPelajaran}',
            durasi: kuis.durasi,
            jumlahSoal: kuis.jumlahSoal,
            sisaWaktu: controller.sisaWaktu.value,
            sedangMemuat: memuat,
            saatMulai: controller.aktifkanSematan,
            saatKeluar: controller.konfirmasiKeluar,
          );
        }

        return const Scaffold(
          appBar: QuizzAppbar(),
          body: Column(
            children: [
              NumberBar(),
              CategoryBar(),
              Expanded(child: QuestionArea()),
              BottomBar(),
            ],
          ),
        );
      }),
    );
  }
}
