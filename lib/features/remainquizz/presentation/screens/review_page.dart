import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/features/remainquizz/presentation/arguments/argumen_pembahasan.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pembahasan_controller.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/option_tile.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/pembahasan_number_bar.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/pembahasan_tampilan.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/widgets/app_buttons.dart';

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      PembahasanController(
        Get.find<KuisRepository>(),
        Get.arguments as ArgumenPembahasan,
      ),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Ccolors.primary,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back, color: Ccolors.white),
        ),
        title: Text(
          'Pembahasan',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Ccolors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Obx(() {
        if (controller.sedangMemuat.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final galat = controller.pesanGalat.value;
        final pembahasan = controller.pembahasan.value;
        if (galat != null || pembahasan == null || pembahasan.daftarSoal.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    galat ?? 'Pembahasan tidak ditemukan.',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  CPrimarybutton(text: 'Coba lagi', onPressed: controller.muat),
                ],
              ),
            ),
          );
        }

        return Column(
          children: [
            const PembahasanNumberBar(),
            _BilahKuis(judul: controller.kuis.judul),
            Expanded(child: _IsiSoal(controller: controller)),
            _BagianBawah(controller: controller),
          ],
        );
      }),
    );
  }
}

/// Strip abu-abu berisi nama kuis.
class _BilahKuis extends StatelessWidget {
  const _BilahKuis({required this.judul});

  final String judul;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Ccolors.grey.withOpacity(0.2),
        border: Border.all(color: Ccolors.borderPrimary),
      ),
      child: Text(
        judul,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: Ccolors.darkGrey),
      ),
    );
  }
}

class _IsiSoal extends StatelessWidget {
  const _IsiSoal({required this.controller});

  final PembahasanController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final indeks = controller.indeksSoal.value;
      final item = controller.soalAktif;
      final soal = item.soal;
      final idDipilih = soal.idPilihanTerpilih;

      return SingleChildScrollView(
        // Key baru tiap soal supaya posisi gulir kembali ke atas.
        key: ValueKey(indeks),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (soal.gambarUrl != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                  imageUrl: soal.gambarUrl!,
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
                ),
              ),
              const SizedBox(height: 12),
            ],
            Text(soal.teks, style: Theme.of(context).textTheme.bodyLarge),
            if (item.tidakDijawab) ...[
              const SizedBox(height: 8),
              Text(
                'Tidak dijawab',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Ccolors.error),
              ),
            ],
            const SizedBox(height: 12),
            for (var a = 0; a < soal.pilihan.length; a++)
              OptionTile(
                index: a,
                text: soal.pilihan[a].teks,
                imageUrl: soal.pilihan[a].gambarUrl,
                color: soal.pilihan[a].id == item.idPilihanBenar
                    ? Ccolors.succes
                    : soal.pilihan[a].id == idDipilih
                    ? Ccolors.error
                    : null,
              ),
          ],
        ),
      );
    });
  }
}

/// Panel alasan (hanya bila ada) di atas tombol Sebelumnya/Berikutnya.
class _BagianBawah extends StatelessWidget {
  const _BagianBawah({required this.controller});

  final PembahasanController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final alasan = controller.soalAktif.alasan?.trim();
      final adaAlasan = alasan != null && alasan.isNotEmpty;

      return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (adaAlasan) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Ccolors.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.sizeOf(context).height * 0.25,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Alasan jawaban',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Ccolors.darkprimary,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            alasan,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: controller.soalPertama
                          ? null
                          : controller.soalSebelumnya,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Ccolors.darkprimary,
                        side: const BorderSide(color: Ccolors.darkprimary),
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Sebelumnya'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: controller.soalTerakhir
                          ? () => Get.back()
                          : controller.soalBerikutnya,
                      style: FilledButton.styleFrom(
                        backgroundColor: Ccolors.secondary,
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        controller.soalTerakhir ? 'Selesai' : 'Berikutnya',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}