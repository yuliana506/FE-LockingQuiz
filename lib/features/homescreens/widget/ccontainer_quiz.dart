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
    required this.colorStatus, this.onTap,
  });

  final String  titleQuizz, author, minskor, skorakhir, status;
  final String? gambarUrl;
  final Color colorStatus;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return GestureDetector(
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 142,
                  width: double.infinity,
                  child: GambarJaringan(url: gambarUrl, fit: BoxFit.cover,)
                ),
                Positioned(
                  right: 16,
                  top: 14,
                  child: Container(
                    decoration: BoxDecoration(
                      color: colorStatus,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 2,
                        horizontal: 9,
                      ),
                      child: Text(
                        status,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Ccolors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Container(
              height: 78,
              decoration: BoxDecoration(
                color: dark ? Ccolors.darkGrey : Ccolors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          titleQuizz,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: dark ? Ccolors.white : Ccolors.dark,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          author,
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: Ccolors.primary),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          minskor,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Ccolors.primary,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          skorakhir,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Ccolors.primary,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
