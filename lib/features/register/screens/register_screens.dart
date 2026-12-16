import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/register/controller/registercontroller.dart';
import 'package:quizz_app/features/register/screens/widgets/Cbutton_register.dart';
import 'package:quizz_app/features/register/screens/widgets/Cform_register.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/text_strings.dart';

class RegisterScreens extends StatelessWidget {
  const RegisterScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterController());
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
                    Ctext.registertitle,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineLarge?.copyWith(color: Ccolors.accent),
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    Ctext.subRegister,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineSmall?.copyWith(color: Ccolors.accent),
                    maxLines: 2,
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(height: 24),
                  CformRegister(),

                  const SizedBox(height: 12),
                  Column(
                    children: [
                      Obx(
                        () => CbuttonRegister(
                          color: Ccolors.buttonPrimary,
                          text: Ctext.buttonRegister,
                          icon: Icons.arrow_forward_ios_outlined,
                          isLoading: controller.isLoading.value,
                          onTap: controller.register,
                        ),
                      ),
                      const SizedBox(height: 12),
                      RichText(
                        text: TextSpan(
                          text: Ctext.registerCaption1,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontSize: 14, color: Ccolors.white),
                          children: <TextSpan>[
                            TextSpan(
                              text: Ctext.registerCaption2,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    fontSize: 14,
                                    color: Ccolors.secondary,
                                    fontWeight: FontWeight.bold,
                                  ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Get.back();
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
