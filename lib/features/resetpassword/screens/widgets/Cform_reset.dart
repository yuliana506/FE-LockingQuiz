import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/forgetpassword/controller/forget_controller.dart';
import 'package:quizz_app/features/register/validators/auth_validators.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/sizes.dart';
import 'package:quizz_app/util/constans/text_strings.dart';

class CformReset extends StatelessWidget {
  const CformReset({super.key});

  InputDecoration _dekorasi(String label, {Widget? suffixIcon}) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Ccolors.white),
      floatingLabelStyle: const TextStyle(color: Ccolors.white),
      errorStyle: const TextStyle(color: Ccolors.white),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Ccolors.darkprimary.withOpacity(0.5),
      border: const OutlineInputBorder(borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Ccolors.secondary, width: 2.0),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LupaPasswordController>();
    final gayaTeks = Theme.of(
      context,
    ).textTheme.bodyLarge?.copyWith(color: Ccolors.white);

    return Form(
      key: controller.passwordFormKey,
      child: Column(
        children: [
          Obx(
            () => TextFormField(
              controller: controller.passwordBaru,
              obscureText: controller.hidePassword.value,
              textInputAction: TextInputAction.next,
              onChanged: (_) => controller.clearServerError('password'),
              validator: (v) =>
                  controller.serverError('password') ??
                  AuthValidators.password(v),
              style: gayaTeks,
              decoration: _dekorasi(
                Ctext.resetnewPassword,
                suffixIcon: IconButton(
                  onPressed: controller.hidePassword.toggle,
                  icon: Icon(
                    controller.hidePassword.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: Ccolors.white,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: Csizes.spaceBtwItems),
          Obx(
            () => TextFormField(
              controller: controller.konfirmasiPassword,
              obscureText: controller.hideKonfirmasi.value,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => controller.aturPasswordBaru(),
              validator: (v) => AuthValidators.konfirmasiPassword(
                v,
                controller.passwordBaru.text,
              ),
              style: gayaTeks,
              decoration: _dekorasi(
                Ctext.resetrewritePassword,
                suffixIcon: IconButton(
                  onPressed: controller.hideKonfirmasi.toggle,
                  icon: Icon(
                    controller.hideKonfirmasi.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: Ccolors.white,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: Csizes.spaceBtwItems),
        ],
      ),
    );
  }
}