import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/homescreens/controller/beranda_controller.dart';
import 'package:quizz_app/features/homescreens/widget/container_matkul.dart';
import 'package:quizz_app/features/homescreens/widget/keterangan_daftar.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/daftar_kuis_page.dart';

class CcontainerMapelGrid extends StatelessWidget {
  const CcontainerMapelGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BerandaController>();

    return Obx(() {
      final daftar = controller.daftarMapel;

      if (daftar.isEmpty) {
        if (controller.sedangMemuat.value) {
          return const SizedBox(
            height: 100,
            child: Center(child: CircularProgressIndicator()),
          );
        }
        final galat = controller.pesanGalat.value;
        return KeteranganDaftar(
          tinggi: 100,
          pesan: galat ?? 'Belum ada mata pelajaran untuk kelasmu.',
          onCobaLagi: galat == null ? null : controller.muat,
        );
      }

      return SizedBox(
        height: 100,
        child: GridView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: daftar.length,
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisSpacing: 10,
            mainAxisExtent: 250,
          ),
          itemBuilder: (context, index) {
            final mapel = daftar[index];
            return CcontainerMatkul(
              titleMapel: mapel.nama,
              kelas: mapel.namaKelas ?? '',
              banyakKuis: '${mapel.jumlahKuis} kuis tersedia',
              gambarUrl: mapel.gambarUrl,
              progress: mapel.progresPersen / 100,
              onTap: () async {
                await Get.to(() => DaftarKuisPage(mataPelajaran: mapel.nama));
                controller.muat();
              },
            );
          },
        ),
      );
    });
  }
}