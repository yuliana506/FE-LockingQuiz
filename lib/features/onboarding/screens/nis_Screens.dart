import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:quizz_app/features/onboarding/controller/onboardingcontroller/onboarding_controller.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/button_onboarding.dart';
import 'package:quizz_app/features/onboarding/screens/widgets/onboarding_progress_bar.dart';
import 'package:quizz_app/features/onboarding/validator/biodata_validators.dart';
import 'package:quizz_app/util/constans/colors.dart';

class NisScreens extends StatelessWidget {
  const NisScreens({super.key});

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
                    Obx(() {
                      final String name = controller.nama.value;
                      return Text(
                        "Keren, $name Berapa Nomor Induk Siswa (NIS/NISN) kamu?",
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(color: Ccolors.accent),
                        maxLines: 2,
                        textAlign: TextAlign.start,
                      );
                    }),
                    const SizedBox(height: 16),
                    Form(
                      key: controller.nisFormKey,
                      child: TextFormField(
                        controller: controller.nisController,
                        validator: BiodataValidators.nis,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        maxLength: 20,
                        onChanged: (value) => controller.nis.value = value,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          counterText: '',
                          hintText: "Ketikan NIS/NISN disini...",
                          hintStyle: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                          ),
                          errorStyle: const TextStyle(color: Colors.redAccent),
                          filled: true,
                          fillColor: Ccolors.darkprimary,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '*NIS digunakan untuk validasi kartu ujian digitalmu di sekolah',
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: Ccolors.accent),
                      maxLines: 2,
                      textAlign: TextAlign.start,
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