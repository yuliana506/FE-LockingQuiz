import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';
import 'package:quizz_app/features/homescreens/widget/cprofile_home.dart';
import 'package:quizz_app/features/profile/controller/profile_controller.dart';
import 'package:quizz_app/features/profile/profile_screens.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/text_strings.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class ChomeAppbar extends StatelessWidget implements PreferredSizeWidget {
  const ChomeAppbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final controller = Get.put(ProfileController());
    return AppBar(
      leading: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: SizedBox(
          height: 39,
          width: 39,
          child: Obx(
            () => CprofileHomeScreen(
              fotoUrl: controller.fotoUrl,
              onTap: () => Get.to(ProfileScreens()),
              isLoading: controller.isUploadingFoto.value,
            ),
          ),
        ),
      ),
      title: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Ctext.appBarTitle,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Ccolors.grey),
          ),
          Text(
            controller.nama,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: dark ? Ccolors.light : Ccolors.darkGrey,
              fontWeight: FontWeight.bold,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Stack(
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.notifications_none,
                  color: dark ? Ccolors.accent : Ccolors.black,
                ),
              ),
              Positioned(
                right: 17,
                top: 17,
                child: Container(
                  height: 8,
                  width: 8,
                  decoration: BoxDecoration(
                    color: Ccolors.buttonPrimary,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
      centerTitle: false,
    );
  }
}
