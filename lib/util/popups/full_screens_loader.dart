import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:quizz_app/common/widgets/loader/animation_loader.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class CfullScreenloader {
  static void openLoadingDialog(String text, String animation) {
    final size = MediaQuery.of(Get.context!).size;
    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Container(
          color: ChelperDictionary.isDarkMode(Get.context!)
              ? Ccolors.dark
              : Ccolors.white,
          width: size.width,
          height: size.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 250),
              CanimationLoaderWidget(
                text: text,
                animation: animation,
                showAction: false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // stop the currently open loading dialog

  // this method doesn't return anything

  static void stopLoading() {
    if (Get.overlayContext != null &&
        Navigator.of(Get.overlayContext!).canPop()) {
      Navigator.of(Get.overlayContext!).pop();
    } else if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }
}
