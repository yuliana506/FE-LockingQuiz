import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:quizz_app/features/otp/screens/widgets%20copy/Cbutton_otp.dart';
import 'package:quizz_app/features/otp/screens/widgets%20copy/Cform_otp.dart';
import 'package:quizz_app/features/register/screens/register_screens.dart';
import 'package:quizz_app/features/resetpassword/screens/reset_password.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/text_strings.dart';

class OtpScreens extends StatelessWidget {
  const OtpScreens({super.key});

  @override
  Widget build(BuildContext context) {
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
                  const SizedBox(height: 24),
                  CformOtp(),

                  // tombol mulai
                  // CbuttonPrimary(color: Ccolors.darkprimary,
                  // text: Ctext.wellcome,
                  // icon: Icons.arrow_forward_ios_outlined,
                  // onTap: ()=> Get.to(()=> OnboardingScreen()),),
                  const SizedBox(height: 12),
                  Column(
                    children: [
                      CbuttonOtp(
                        color: Ccolors.buttonPrimary,
                        text: Ctext.buttonOtp,
                        icon: Icons.arrow_forward_ios_outlined,
                        onTap: () => Get.to(() => ResetScreens()),
                      ),
                      const SizedBox(height: 12),
                      RichText(
                        text: TextSpan(
                          text: Ctext.otpCaption1,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontSize: 14, color: Ccolors.white),
                          children: <TextSpan>[
                            TextSpan(
                              text: Ctext.otpCaption2,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    color: Ccolors.secondary,
                                    fontWeight: FontWeight.bold,
                                  ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Get.to(() => const RegisterScreens());
                                },
                            ),
                          ],
                        ),
                      ),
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
