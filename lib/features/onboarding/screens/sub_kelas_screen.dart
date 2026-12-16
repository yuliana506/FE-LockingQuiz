import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/onboarding/controller/onboardingcontroller/onboarding_controller.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/button_onboarding.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/category_container.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/onboarding_progress_bar.dart';
import 'package:quizz_app/util/constans/colors.dart';

class SubKelasScreen extends StatelessWidget {
  const SubKelasScreen({super.key});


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
                      "Sekarang kamu duduk dikelas berapa?",
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(color: Ccolors.accent),
                      maxLines: 2,
                      textAlign: TextAlign.start,
                    ),

                    const SizedBox(height: 16),
                    
                    // List subkelas
                    Expanded(
                      child: Obx((){
                        if (controller.isLoading.value && controller.kelasList.isEmpty) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                          
                        }
                        if (controller.kelasList.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Daftar sub kelas belum dibuat',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Ccolors.accent),

                                ),
                                TextButton(
                                  onPressed: controller.fetchTingkat, 
                                  child: const Text('coba lagi'))
                              ],
                            ),
                          );
                        }

                        final selectedId = controller.selectedKelasId.value;

                        
                      return ListView.separated(
                        itemCount: controller.kelasList.length,
                        
                        separatorBuilder: (_,__) => const SizedBox(height: 10,),
                        itemBuilder: (_, i) {
                          final j = controller.kelasList[i];
                          return 
                          SizedBox(
                            height: 64,
                            child: 
                              CategoryContainer(
                                data: j.nama, 
                                onTap: () => controller.pilihKelasItem(j), 
                                isSelected: selectedId == j.id),
                            );
                          
                        },
                        );
                    
                    })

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
