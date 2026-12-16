import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:quizz_app/features/onboarding/controller/onboardingcontroller/onboarding_controller.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/button_onboarding.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/onboarding_progress_bar.dart';
import 'package:quizz_app/util/constans/colors.dart';

class FinallyScreen extends StatelessWidget {
  const FinallyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = Get.find<OnboardingController>();
    return Scaffold(
      backgroundColor: Ccolors.primary,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const OnboardingProgressBar(),

            const SizedBox(height: 24),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "selamat kamu telah berhasil mengisi biodata dengan lengkap!",
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(color: Ccolors.accent),
                      maxLines: 2,
                      textAlign: TextAlign.start,
                    ),
                    const SizedBox(height: 98),

                    Center(
                      child: Lottie.asset(
                        'assets/img/Student girls collaboration.json',
                        width: 287,
                        height: 268,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const Spacer(),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: ConboardingButton(
                        color: Ccolors.secondary,
                        text: 'Selesai',
                        icon: Icons.arrow_forward_ios_outlined,
                        onTap: () => controller.completedOnboarding(),
                      ),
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
