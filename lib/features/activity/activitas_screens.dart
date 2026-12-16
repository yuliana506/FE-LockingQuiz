import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/activity/controller/activitas_ui_controller.dart';
import 'package:quizz_app/features/activity/widgets/build_tab_items.dart';
import 'package:quizz_app/features/homescreens/widget/ccontainer_quiz.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/riwayat_kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/util/constans/colors.dart';

class ActivitasScreens extends StatefulWidget {
  const ActivitasScreens({super.key});

  @override
  State<ActivitasScreens> createState() => _ActivitasScreensState();
}

class _ActivitasScreensState extends State<ActivitasScreens> {
  final controller = Get.put(
    AktivitasUiController(Get.find<KuisRepository>()),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.muat());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Text(
              'History',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Ccolors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Obx(
              () => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    BuildTabItems(
                      title: 'Sudah Selesai',
                      icon: Icons.hourglass_bottom,
                      isSelected: controller.tabTerpilih.value == 0,
                      onTap: () => controller.tabTerpilih.value = 0,
                      context: context,
                    ),
                    const SizedBox(width: 12),
                    BuildTabItems(
                      title: 'Berlangsung',
                      icon: Icons.hourglass_top,
                      isSelected: controller.tabTerpilih.value == 1,
                      onTap: () => controller.tabTerpilih.value = 1,
                      context: context,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: RefreshIndicator(
                onRefresh: controller.muat,
                child: Obx(_daftar),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _daftar() {
    final daftar = controller.daftarTampil;
    final memuat = controller.sedangMemuat.value;
    final galat = controller.pesanGalat.value;

    if (memuat && daftar.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (galat != null || daftar.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(32),
        children: [
          Text(
            galat ?? 'Belum ada kuis pada kategori ini',
            textAlign: TextAlign.center,
          ),
        ],
      );
    }

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      itemCount: daftar.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (_, index) => _kartu(daftar[index]),
    );
  }

  Widget _kartu(RiwayatKuis r) {
    final lulus = r.lulus == true;

    return CcontainerQuiz(
      gambarUrl: r.gambarUrl,
      titleQuizz: r.judul,
      author: r.namaGuru == null ? '' : 'Oleh: ${r.namaGuru}',
      minskor: 'minimal skor: ${r.nilaiKelulusan}',
      skorakhir: r.nilai == null
          ? 'belum ada skor'
          : 'skor akhir : ${r.nilai}/100',
      status: r.berlangsung ? 'Lanjutkan' : (lulus ? 'Lulus' : 'Remidi'),
      colorStatus: r.berlangsung
          ? Ccolors.primary
          : (lulus ? Ccolors.succes : Ccolors.error),
      onTap: () => controller.pilihRiwayat(r),
    );
  }
}