import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:quizz_app/features/onboarding/screens/onboarding_screens.dart';
import 'package:quizz_app/features/wellcome/screens/widgets/cbutton_primary.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/text_strings.dart';

class LoadingQuizz extends StatelessWidget {
  const LoadingQuizz({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Ccolors.primary,
      body: Stack(
        children: [
          Expanded(
            child: SizedBox(
              height: double.infinity,
              width: double.infinity,
              child: Image.asset(
                'assets/img/loading_quizz.png',
                fit: BoxFit.fill,
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    Ctext.wellcome,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineLarge?.copyWith(color: Ccolors.accent),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    Ctext.subwellcome,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineSmall?.copyWith(color: Ccolors.accent),
                    maxLines: 2,
                    textAlign: TextAlign.center,
                  ),

                  const Spacer(),
                  // tombol mulai
                  CbuttonPrimary(
                    color: Ccolors.darkprimary,
                    text: Ctext.wellcome,
                    icon: Icons.arrow_forward_ios_outlined,
                    onTap: () => Get.to(() => OnboardingScreen()),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
