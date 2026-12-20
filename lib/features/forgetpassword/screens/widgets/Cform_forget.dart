import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/forgetpassword/controller/forget_controller.dart';
import 'package:quizz_app/features/register/validators/auth_validators.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/sizes.dart';
import 'package:quizz_app/util/constans/text_strings.dart';

class CformForget extends StatelessWidget {
  const CformForget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LupaPasswordController>();

    return Form(
      key: controller.emailFormKey,
      child: Column(
        children: [
          TextFormField(
            controller: controller.email,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            onChanged: (_) => controller.clearServerError('email'),
            onFieldSubmitted: (_) => controller.kirimKodeOtp(),
            validator: (v) =>
                controller.serverError('email') ?? AuthValidators.email(v),
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: Ccolors.white),
            decoration: InputDecoration(
              labelText: Ctext.forgetEmail,
              labelStyle: const TextStyle(color: Ccolors.white),
              floatingLabelStyle: const TextStyle(color: Ccolors.white),
              errorStyle: const TextStyle(color: Ccolors.white),
              filled: true,
              fillColor: Ccolors.darkprimary.withOpacity(0.5),
              border: const OutlineInputBorder(borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Ccolors.secondary,
                  width: 2.0,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: Csizes.spaceBtwItems),
        ],
      ),
    );
  }
}