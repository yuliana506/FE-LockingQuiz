import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:quizz_app/util/constans/colors.dart';

class CcontainerHome extends StatelessWidget {
  const CcontainerHome({
    super.key,
    required this.title,
    required this.subTitle,
    required this.buttonCaption,
    required this.onTap,
  });

  final String title, subTitle, buttonCaption;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Ccolors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Stack(
          children: [
            Image.asset(
              'assets/img/container_group_1.png',
              fit: BoxFit.cover,
              height: 127.47,
              width: 349.22,
            ),

            Positioned(
              top: 0,
              right: 0,
              child: SizedBox(
                width: 150,
                height: 120,
                child: LottieBuilder.asset(
                  'assets/img/robot.json',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              width: 204,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.check_circle_outline_outlined,
                        size: 14,
                        color: Ccolors.white,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        title,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Ccolors.accent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    subTitle,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Ccolors.white),
                    maxLines: 2,
                    textAlign: TextAlign.start,
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              child: ElevatedButton(
                onPressed: onTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                    side: BorderSide.none,
                  
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 2,
                    horizontal: 24,
                  ),
                  child: Row(
                    children: [
                      Text(
                        buttonCaption,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Ccolors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_sharp,
                        color: Ccolors.primary,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
