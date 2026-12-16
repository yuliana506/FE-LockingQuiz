import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:quizz_app/features/profile/controller/profile_controller.dart';
import 'package:quizz_app/features/profile/edit_profile_screens.dart';
import 'package:quizz_app/features/profile/widgets/list_profile.dart';
import 'package:quizz_app/features/profile/widgets/profile_image.dart';
import 'package:quizz_app/util/constans/colors.dart';

class ProfileScreens extends StatelessWidget {
  const ProfileScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    return Scaffold(
      backgroundColor: Ccolors.primary,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: -40,
            right: 0,
            left: 0,
            child: SizedBox(
              height: 443.66,
              width: double.infinity,
              child: Image.asset(
                'assets/img/pattern_wellcome.png',
                fit: BoxFit.cover,
                opacity: const AlwaysStoppedAnimation(0.5),
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Profile',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: Ccolors.white,
                              fontWeight: FontWeight.bold,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      Center(
                        child: Obx(
                          () => CprofileImage(
                            fotoUrl: controller.fotoUrl,
                            isLoading: controller.isUploadingFoto.value,
                            onTap: () {
                              controller.siapkanForm();
                              Get.to(() => const EditProfileScreens());
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                  Positioned(
                    top: 230,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Ccolors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 8,
                          right: 8,
                          top: 8,
                        ),
                        child: ListProfile(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
