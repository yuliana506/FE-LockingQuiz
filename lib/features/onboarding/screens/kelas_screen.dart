import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/onboarding/controller/onboardingcontroller/onboarding_controller.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/button_onboarding.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/onboarding_progress_bar.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/option_card.dart';
import 'package:quizz_app/util/constans/colors.dart';

class KelasScreen extends StatelessWidget {
  const KelasScreen({super.key});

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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Sekarang kamu duduk di kelas berapa?",
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(color: Ccolors.accent),
                      maxLines: 2,
                      textAlign: TextAlign.start,
                    ),

                    const SizedBox(height: 16),
                    // Daftar kelas 
                                 // Daftar jurusan dari server (GET /jurusan)
                    Expanded(
                      child: Obx(() {
                        if (controller.isLoading.value &&
                            controller.tingkatList.isEmpty) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (controller.tingkatList.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Daftar jurusan belum bisa dimuat.',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(color: Ccolors.accent),
                                ),
                                TextButton(
                                  onPressed: controller.fetchTingkat,
                                  child: const Text('Coba lagi'),
                                ),
                              ],
                            ),
                          );
                        }

                        final selectedId = controller.selectedTingkatId.value;

                        return GridView.builder(
                          itemCount: controller.tingkatList.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 0.85,
                          ),
                          itemBuilder: (_, i) {
                            final j = controller.tingkatList[i];
                            return OptionCard(
                              label: j.romawi,
                              imageUrl:j.ikonUrl,
                              isSelected: selectedId == j.id,
                              onTap: () => controller.pilihTingkatItem(j), 
                            );
                          },
                        );
                      }),
                    ),

                    const Spacer(),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: ConboardingButton(
                        color: Ccolors.secondary,
                        text: 'Selanjutnya',
                        icon: Icons.arrow_forward_ios_outlined,
                        onTap: () => controller.nextPage(),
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
