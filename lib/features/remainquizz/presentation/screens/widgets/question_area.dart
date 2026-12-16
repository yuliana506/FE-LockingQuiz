import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pengerjaan_controller.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/option_tile.dart';
import 'package:quizz_app/util/constans/colors.dart';

class QuestionArea extends StatelessWidget {
  const QuestionArea({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PengerjaanController>();

    return Obx(() {
      final indeks = controller.indeksSoal.value;
      final soal = controller.soalAktif;
      final idDipilih = controller.jawaban[indeks];

      return ListView(
        key: ValueKey(indeks),
        padding: const EdgeInsets.all(16),
        children: [
          if (soal.gambarUrl != null) ...[
            CachedNetworkImage(
              imageUrl: soal.gambarUrl!,
              fit: BoxFit.fitWidth,
              placeholder: (_, __) => const SizedBox(
                height: 120,
                child: Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
            ),
            const SizedBox(height: 12),
          ],
          Text(
            soal.teks,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Ccolors.dark,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.justify,
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < soal.pilihan.length; i++)
            OptionTile(
              index: i,
              text: soal.pilihan[i].teks,
              imageUrl: soal.pilihan[i].gambarUrl,
              color: idDipilih == soal.pilihan[i].id ? Ccolors.primary : null,
              onTap: () => controller.pilihJawaban(soal.pilihan[i].id),
            ),
        ],
      );
    });
  }
}