import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/widgets/gambar_jaringan.dart';

class CcontainerMatkul extends StatelessWidget {
  const CcontainerMatkul({
    super.key,
    required this.titleMapel,
    required this.kelas,
    required this.banyakKuis,
    this.gambarUrl,
    this.progress = 0,
    this.onTap,
  });

  final String titleMapel, kelas, banyakKuis;
  final double progress;
  final String? gambarUrl;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final clampedProgress = progress.clamp(0.0, 1.0);
    final percentageText = '${(clampedProgress * 100).round()}%';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        height: 92,
        decoration: BoxDecoration(
          color: Ccolors.darkprimary,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: GambarJaringan(url: gambarUrl, opacity: 0.4,)
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          titleMapel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: Ccolors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Text(
                          kelas,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Ccolors.white,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                        Text(
                          banyakKuis,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Ccolors.white,
                                fontWeight: FontWeight.normal,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: 60,
                        width: 60,
                        child: CircularProgressIndicator(
                          value: clampedProgress,
                          color: Ccolors.primary,
                          backgroundColor: Ccolors.white,
                          semanticsValue: percentageText,
                          year2023: false,
                          strokeWidth: 5,
                          
                        ),
                      ),
                      Text(
                        percentageText,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Ccolors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
