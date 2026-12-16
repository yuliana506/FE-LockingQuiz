import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/aboutquizz/screens/widgets/bottom_nav_about.dart';
import 'package:quizz_app/features/aboutquizz/screens/widgets/header_about.dart';
import 'package:quizz_app/features/aboutquizz/screens/widgets/list_category_about.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/exceptions/kuis_tampilan.dart';
import 'package:quizz_app/features/remainquizz/presentation/arguments/argumen_pembahasan.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/mulai_kuis.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/text_strings.dart';
import 'package:quizz_app/util/helpers/helper.dart';
import 'package:quizz_app/util/routes/app_routes.dart';
import 'package:quizz_app/util/widgets/gambar_jaringan.dart';

class AboutQuizz extends StatelessWidget {
  const AboutQuizz({super.key, required this.kuis});

  final Kuis kuis;

  String get _teksTombol {
    if (kuis.sedangDikerjakan) return 'Lanjutkan kuis';
    if (kuis.perluRemidi) return 'Remidi';
    return 'Mulai kuis';
  }

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final percobaan = kuis.percobaanTerakhir;
    final adaPembahasan = percobaan != null && !percobaan.sedangBerlangsung;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: Get.back,
          icon: const Icon(Icons.close, color: Ccolors.primary),
        ),
        title: Text(
          'About Quizz',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Ccolors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                clipBehavior: Clip.antiAlias,
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: GambarJaringan(url: kuis.gambarMapelUrl),
              ),
            ),
            const SizedBox(height: 12),
            HeaderAbout(titleAbout: kuis.judul, author: kuis.teksPenulis),
            const SizedBox(height: 12),
            // Divider(
            //   thickness: 2,
            //   height: 2,
            //   indent: 16,
            //   endIndent: 16,
            //   color: Ccolors.grey.withOpacity(0.4),
            // ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListCategoryAbout(kuis: kuis,),
            ),
            // Divider(
            //   thickness: 2,
            //   height: 2,
            //   indent: 16,
            //   endIndent: 16,
            //   color: Ccolors.grey.withOpacity(0.4),
            // ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Ctext.deskripsiAbout,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: dark ? Ccolors.white : Ccolors.darkerGrey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    kuis.deskripsi?.trim().isNotEmpty == true
                        ? kuis.deskripsi!
                        : 'Belum ada deskripsi untuk kuis ini.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: dark ? Ccolors.white : Ccolors.darkerGrey,
                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
      // Sementara, sampai ButtonAboutBar disesuaikan.
      bottomNavigationBar: ButtonAboutBar(
        teksTombol: _teksTombol,
        onMulai: kuis.sudahLulus ? null : () => mulaiKuis(kuis),
        onPembahasan:  adaPembahasan
    ? () => Get.toNamed(
        Routes.review,
        arguments: ArgumenPembahasan(percobaanId: percobaan.id, kuis: kuis),
      )
    : null,
            
      )
    );
  }
}