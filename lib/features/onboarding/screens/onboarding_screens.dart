import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:quizz_app/features/onboarding/controller/onboardingcontroller/onboarding_controller.dart';
import 'package:quizz_app/features/onboarding/screens/finally_sceen.dart';
import 'package:quizz_app/features/onboarding/screens/identityScreen.dart';
import 'package:quizz_app/features/onboarding/screens/jurusan_screen.dart';
import 'package:quizz_app/features/onboarding/screens/kelas_screen.dart';
import 'package:quizz_app/features/onboarding/screens/nis_Screens.dart';
import 'package:quizz_app/features/onboarding/screens/sub_kelas_screen.dart';
import 'package:quizz_app/util/constans/colors.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final OnboardingController controller = Get.put(OnboardingController());

    return Scaffold(
      backgroundColor: Ccolors.primary,
      body: PageView(
        controller: controller.pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          Identityscreen(),
          NisScreens(),
          JurusanScreen(),
          KelasScreen(),
          SubKelasScreen(),
          FinallyScreen(),

        ],
      ),
    );
  }
}