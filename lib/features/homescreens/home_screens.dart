import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:quizz_app/features/homescreens/controller/beranda_controller.dart';
import 'package:quizz_app/features/homescreens/widget/cappbar_home.dart';
import 'package:quizz_app/features/homescreens/widget/ccontainer_category.dart';
import 'package:quizz_app/features/homescreens/widget/ccontainer_mapel_grid.dart';
import 'package:quizz_app/features/homescreens/widget/ccontainer_quizz_grid.dart';
import 'package:quizz_app/features/homescreens/widget/container_home_page.dart';
import 'package:quizz_app/features/homescreens/widget/divider_home_screens.dart';
import 'package:quizz_app/features/kuishariini/screens/kuis_hari_ini_page.dart';
import 'package:quizz_app/util/constans/text_strings.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class HomeScreens extends StatelessWidget {
  const HomeScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final beranda = Get.find<BerandaController>();
    return Scaffold(
      appBar: ChomeAppbar(),
      body: RefreshIndicator(
        onRefresh: beranda.muat,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                // head container
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: CcontainerHome(
                    title: Ctext.titleContainer,
                    subTitle: Ctext.subContainer,
                    buttonCaption: Ctext.buttonCaptionContain,
                    onTap: () => Get.to(() => const KuisHariIniPage())
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // container category
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: CcontainerCategory(),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: DividerHomeScreens(
                  title: Ctext.dividerQuizz,
                  subTitle: Ctext.dividerlainnya,
                ),
              ),

              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: CcontainerMapelGrid(),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: DividerHomeScreens(
                  title: Ctext.dividerAltivitas,
                  subTitle: Ctext.dividerlainnya,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: CcontainerQuizzGrid(),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
