import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/sizes.dart';
import 'package:quizz_app/util/constans/text_strings.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class CformReset extends StatelessWidget {
  CformReset({super.key});

  @override
  Widget build(BuildContext context) {
    // final controller = Get.find<LoginController>();
    final dark = ChelperDictionary.isDarkMode(context);
    return Form(
      // key: controller.loginFormKey,
      child: Column(
        children: [
          TextFormField(
            // controller: controller.email,
            obscureText: false,
            // validator: (value) => Cvalidator.validateEmail(value),
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: Ccolors.white),
            decoration: InputDecoration(
              labelText: Ctext.resetnewPassword,
              labelStyle: TextStyle(color: Ccolors.white),
              floatingLabelStyle: TextStyle(color: Ccolors.white),
              filled: true,
              fillColor: Ccolors.darkprimary.withOpacity(0.5),

              border: const OutlineInputBorder(borderSide: BorderSide.none),
              // Border saat kursor berada di dalam input (Fokus)
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Ccolors.secondary,
                  width: 2.0,
                ),
              ),

              // Border saat input aktif tapi tidak fokus (Opsional)
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: Csizes.spaceBtwItems),
          TextFormField(
            // controller: controller.email,
            obscureText: false,
            // validator: (value) => Cvalidator.validateEmail(value),
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: Ccolors.white),
            decoration: InputDecoration(
              labelText: Ctext.resetrewritePassword,
              labelStyle: TextStyle(color: Ccolors.white),
              floatingLabelStyle: TextStyle(color: Ccolors.white),
              filled: true,
              fillColor: Ccolors.darkprimary.withOpacity(0.5),

              border: const OutlineInputBorder(borderSide: BorderSide.none),
              // Border saat kursor berada di dalam input (Fokus)
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Ccolors.secondary,
                  width: 2.0,
                ),
              ),

              // Border saat input aktif tapi tidak fokus (Opsional)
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
