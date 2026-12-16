import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';
import 'package:quizz_app/util/soundsApp/sound_manager.dart';
class CLoaders {
  static void hideSnackBar() =>
      ScaffoldMessenger.of(Get.context!).hideCurrentSnackBar();

  static void CustomToast({required message}) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(
        elevation: 0,
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.transparent,
        content: Container(
          padding: const EdgeInsets.all(12.0),
          margin: const EdgeInsets.symmetric(horizontal: 30),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: ChelperDictionary.isDarkMode(Get.context!)
                ? Ccolors.darkGrey.withOpacity(0.9)
                : Ccolors.grey.withOpacity(0.9),
          ),
          child: Center(
            child: Text(
              message,
              style: Theme.of(Get.context!).textTheme.labelLarge,
            ),
          ),
        ),
      ),
    );
  }

  static void successSnackBar({required title, message = '', duration = 3}) {
    SoundManager.play('sounds/success.mp3');
    Get.snackbar(
      title,
       message,
       isDismissible: true,
       shouldIconPulse: true,
       colorText: Colors.white,
       backgroundColor: Ccolors.primary,
       snackPosition: SnackPosition.BOTTOM, 
       duration: Duration(seconds: duration),
       margin: const EdgeInsets.all(10),
       icon: const Icon(Icons.check, color: Ccolors.white,));
  }
  static void warningSnackbar({required title, message = ''}) {
    Get.snackbar(
      title,
       message,
       isDismissible: true,
       shouldIconPulse: true,
       colorText: Colors.white,
       backgroundColor: Colors.orangeAccent,
       snackPosition: SnackPosition.BOTTOM, 
       duration: Duration(seconds: 3),
       margin: const EdgeInsets.all(20),
       icon: const Icon(Icons.warning, color: Ccolors.white,));
  }
  static void erorrSnackBar({required title, message = ''}) {
    Get.snackbar(
      title,
       message,
       isDismissible: true,
       shouldIconPulse: true,
       colorText: Colors.white,
       backgroundColor: Colors.red.shade600,
       snackPosition: SnackPosition.BOTTOM, 
       duration: Duration(seconds: 3),
       margin: const EdgeInsets.all(20),
       icon: const Icon(Icons.warning, color: Ccolors.white,));
  }
}