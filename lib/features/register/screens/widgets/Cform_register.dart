import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/register/controller/registercontroller.dart';
import 'package:quizz_app/features/register/validators/auth_validators.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/sizes.dart';
import 'package:quizz_app/util/constans/text_strings.dart';

class CformRegister extends StatelessWidget {
  const CformRegister({super.key});

  InputDecoration _dekorasi(String label, {Widget? suffixIcon}) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Ccolors.white),
      floatingLabelStyle: const TextStyle(color: Ccolors.white),
      errorStyle: const TextStyle(color: Ccolors.white),
      filled: true,
      fillColor: Ccolors.darkprimary.withOpacity(0.5),
      suffixIcon: suffixIcon,
      border: const OutlineInputBorder(borderSide: BorderSide.none),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Ccolors.secondary, width: 2.0),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent, width: 2.0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RegisterController>();
    final style = Theme.of(context).textTheme.bodyLarge?.copyWith(
      color: Ccolors.white,
    );

    return Form(
      key: controller.registerFormKey,
      child: Column(
        children: [
          // TextFormField(
          //   controller: controller.,
          //   keyboardType: TextInputType.emailAddress,
          //   textInputAction: TextInputAction.next,
          //   autocorrect: false,
          //   inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
          //   onChanged: (_) => controller.clearServerError('email'),
          //   validator: (v) =>
          //       controller.serverError('email') ?? AuthValidators.email(v),
          //   style: style,
          //   decoration: _dekorasi(Ctext.registerEmail),
          // ),
          // const SizedBox(height: Csizes.spaceBtwItems),
          TextFormField(
            controller: controller.email,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autocorrect: false,
            inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
            onChanged: (_) => controller.clearServerError('email'),
            validator: (v) =>
                controller.serverError('email') ?? AuthValidators.email(v),
            style: style,
            decoration: _dekorasi(Ctext.registerEmail),
          ),
          const SizedBox(height: Csizes.spaceBtwItems),
          Obx(
            () => TextFormField(
              controller: controller.password,
              obscureText: controller.hidePassword.value,
              textInputAction: TextInputAction.next,
              onChanged: (_) => controller.clearServerError('password'),
              validator: (v) =>
                  controller.serverError('password') ??
                  AuthValidators.password(v),
              style: style,
              decoration: _dekorasi(
                Ctext.registerPassword,
                suffixIcon: IconButton(
                  onPressed: () => controller.hidePassword.value =
                      !controller.hidePassword.value,
                  icon: Icon(
                    controller.hidePassword.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: Csizes.spaceBtwItems),
          Obx(
            () => TextFormField(
              controller: controller.passwordConfirmation,
              obscureText: controller.hideConfirmation.value,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => controller.register(),
              validator: (v) => AuthValidators.konfirmasiPassword(
                v,
                controller.password.text,
              ),
              style: style,
              decoration: _dekorasi(
                Ctext.rewiteregisterPassword,
                suffixIcon: IconButton(
                  onPressed: () => controller.hideConfirmation.value =
                      !controller.hideConfirmation.value,
                  icon: Icon(
                    controller.hideConfirmation.value
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}