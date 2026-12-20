import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:quizz_app/features/activity/activitas_screens.dart';
import 'package:quizz_app/features/class/class_screens.dart';
import 'package:quizz_app/features/homescreens/widget/conatainer_mini.dart';
import 'package:quizz_app/features/kuishariini/screens/kuis_hari_ini_page.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/text_strings.dart';

class CcontainerCategory extends StatelessWidget {
  const CcontainerCategory({super.key});

  @override
  Widget build(BuildContext context) {
    final items =
        <({Color color, String image, String caption, Widget Function() page})>[
          (
            color: Ccolors.secondary,
            image: 'assets/img/container_1.png',
            caption: Ctext.captionMini1,
            page: () => const ClassScreens(),
          ),
          (
            color: Ccolors.colorElse,
            image: 'assets/img/container_2.png',
            caption: Ctext.captionMini2,
            page: () => const KuisHariIniPage(),
          ),
          (
            color: Ccolors.darkprimary,
            image: 'assets/img/container_3.png',
            caption: Ctext.captionMini3,
            page: () => const ActivitasScreens(),
          ),
        ];

    return GridView.builder(
      itemCount: items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 2,
        mainAxisExtent: 170,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return CcontainerMini(
          color: item.color,
          image: item.image,
          caption: item.caption,
          onTap: () => Get.to(item.page),
        );
      },
    );
  }
}
