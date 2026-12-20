import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';
import 'package:quizz_app/util/widgets/gambar_jaringan.dart';

class CcontainerQuiz extends StatelessWidget {
  const CcontainerQuiz({
    super.key,
    this.gambarUrl,
    required this.titleQuizz,
    required this.author,
    required this.minskor,
    required this.skorakhir,
    required this.status,
    required this.colorStatus,
    this.onTap,
  });

  final String titleQuizz, author, minskor, skorakhir, status;
  final String? gambarUrl;
  final Color colorStatus;
  final VoidCallback? onTap;

  static const double _tinggiGambar = 142;
  static const double _lebarMaksKolomSkor = 140;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final tema = Theme.of(context).textTheme;
    final mediaQuery = MediaQuery.of(context);

    // Font sistem yang sangat besar tidak boleh merusak tata letak kartu.
    return MediaQuery(
      data: mediaQuery.copyWith(
        textScaler: mediaQuery.textScaler.clamp(maxScaleFactor: 1.2),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Ccolors.primary.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 1,
                offset: const Offset(4, 10),
                blurStyle: BlurStyle.inner,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: _tinggiGambar,
                    width: double.infinity,
                    child: GambarJaringan(url: gambarUrl, fit: BoxFit.cover),
                  ),
                  Positioned(
                    right: 16,
                    top: 14,
                    child: Container(
                      decoration: BoxDecoration(
                        color: colorStatus,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 2,
                        horizontal: 9,
                      ),
                      child: Text(
                        status,
                        maxLines: 1,
                        style: tema.bodySmall?.copyWith(
                          color: Ccolors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                width: double.infinity,
                color: dark ? Ccolors.darkGrey : Ccolors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 16,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            titleQuizz,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: tema.bodyLarge?.copyWith(
                              color: dark ? Ccolors.white : Ccolors.dark,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            author,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: tema.bodySmall?.copyWith(
                              color: Ccolors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: _lebarMaksKolomSkor,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            minskor,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: tema.bodySmall?.copyWith(
                              color: Ccolors.primary,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            skorakhir,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: tema.bodySmall?.copyWith(
                              color: Ccolors.primary,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}