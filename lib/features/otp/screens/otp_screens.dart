import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:quizz_app/features/forgetpassword/controller/forget_controller.dart';
import 'package:quizz_app/features/otp/screens/widgets%20copy/Cbutton_otp.dart';
import 'package:quizz_app/features/otp/screens/widgets%20copy/Cform_otp.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/text_strings.dart';

class OtpScreens extends StatelessWidget {
  const OtpScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LupaPasswordController>();
    return Scaffold(
      backgroundColor: Ccolors.primary,
      body: Stack(
        children: [
          Positioned(
            top: -200,
            right: 0,
            left: 0,
            child: SizedBox(
              height: 443.66,
              width: double.infinity,
              child: Image.asset(
                'assets/img/pattern_wellcome.png',
                fit: BoxFit.cover,
                opacity: const AlwaysStoppedAnimation(0.5),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Ctext.otpTitle,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineLarge?.copyWith(color: Ccolors.accent),
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    Ctext.otpSubTitle,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineSmall?.copyWith(color: Ccolors.accent),
                    maxLines: 2,
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(height: 8),
                  Obx(
                    () => Text(
                      controller.emailTujuan.value,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Ccolors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const CformOtp(),
                  const SizedBox(height: 24),
                  Column(
                    children: [
                      Obx(
                        () => CbuttonOtp(
                          color: Ccolors.buttonPrimary,
                          text: Ctext.buttonOtp,
                          icon: Icons.arrow_forward_ios_outlined,
                          isLoading: controller.isLoading.value,
                          onTap: controller.verifikasiOtp,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Obx(() {
                        final sisa = controller.sisaDetik.value;
                        final gaya = Theme.of(context).textTheme.titleSmall
                            ?.copyWith(fontSize: 14, color: Ccolors.white);

                        if (sisa > 0) {
                          return Text(
                            'Kirim ulang kode dalam $sisa detik',
                            style: gaya,
                          );
                        }

                        return GestureDetector(
                          onTap: controller.kirimUlangOtp,
                          child: RichText(
                            text: TextSpan(
                              text: Ctext.otpCaption1,
                              style: gaya,
                              children: [
                                TextSpan(
                                  text: Ctext.otpCaption2,
                                  style: gaya?.copyWith(
                                    color: Ccolors.secondary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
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
