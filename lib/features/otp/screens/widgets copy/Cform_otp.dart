import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class CformOtp extends StatelessWidget {
  CformOtp({super.key});

  @override
  Widget build(BuildContext context) {
    // final controller = Get.find<LoginController>();
    final dark = ChelperDictionary.isDarkMode(context);
    return Form(
      // key: controller.loginFormKey,
      child: // otp form
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(5, (i) {
          return SizedBox(
            height: 70,
            width: 48,
            child: TextFormField(
              // controller: controller.otpControllers[i],
              // focusNode: controller.otpFocusNodes[i],
              autofocus: i == 0,
              // onChanged: (value) => controller.onOtpChanged(i, value),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
              inputFormatters: [
                LengthLimitingTextInputFormatter(1),
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: dark ? Ccolors.black : Ccolors.accent,
                border: const OutlineInputBorder(borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: Ccolors.primary,
                    width: 2.0,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          );
        }),
      ),

      // button caption
    );
  }
}
