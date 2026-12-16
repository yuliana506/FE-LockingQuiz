import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/onboarding/controller/onboardingcontroller/onboarding_controller.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/button_onboarding.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/onboarding_progress_bar.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/option_card.dart';
import 'package:quizz_app/util/constans/colors.dart';

class JurusanScreen extends StatelessWidget {
  const JurusanScreen({super.key});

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
                      "Jurusan apa yang kamu tempuh sekarang?",
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(color: Ccolors.accent),
                      maxLines: 2,
                      textAlign: TextAlign.start,
                    ),

                    const SizedBox(height: 16),

                    // Daftar jurusan dari server (GET /jurusan)
                    Expanded(
                      child: Obx(() {
                        if (controller.isLoading.value &&
                            controller.jurusanList.isEmpty) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (controller.jurusanList.isEmpty) {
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
                                  onPressed: controller.fetchJurusan,
                                  child: const Text('Coba lagi'),
                                ),
                              ],
                            ),
                          );
                        }

                        final selectedId = controller.selectedJurusanId.value;

                        return GridView.builder(
                          itemCount: controller.jurusanList.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 0.85,
                          ),
                          itemBuilder: (_, i) {
                            final j = controller.jurusanList[i];
                            return OptionCard(
                              label: j.nama,
                              imageUrl: j.ikonUrl,
                              isSelected: selectedId == j.id,
                              onTap: () => controller.pilihJurusanItem(j), 
                            );
                          },
                        );
                      }),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 12, bottom: 24),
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