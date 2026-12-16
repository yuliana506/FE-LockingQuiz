import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/profile/controller/profile_controller.dart';
import 'package:quizz_app/features/profile/widgets/cfield_profile.dart';
import 'package:quizz_app/features/profile/widgets/profile_elevated_button.dart';
import 'package:quizz_app/features/profile/widgets/profile_image.dart';
import 'package:quizz_app/features/register/validators/auth_validators.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/text_strings.dart';


class EditProfileScreens extends StatelessWidget {
  const EditProfileScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileController>();

    return Scaffold(
      backgroundColor: Ccolors.primary,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: Get.back,
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                  Text(
                    'Profile',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Form(
                  key: c.editFormKey,
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      Obx( () =>
                       CprofileImage(
                          fotoUrl: c.fotoUrl,
                          isLoading: c.isUploadingFoto.value,
                          icon: Icons.add,
                          onTap: c.gantiFoto
                        ),
                      ),
                      const SizedBox(height: 24),
                      CfieldProfil(
                        label: Ctext.profileNama,
                        controller: c.namaC,
                        textInputAction: TextInputAction.next,
                        validator: (v) =>
                            c.serverError('nama_lengkap') ??
                            ProfileController.validasiNama(v),
                        onChanged: (_) => c.clearServerError('nama_lengkap'),
                      ),
                      CfieldProfil(
                        label: Ctext.profileNis,
                        initialValue: c.nis,
                        readOnly: true,
                      ),
                      CfieldProfil(
                        label: Ctext.profileJurusan,
                        initialValue: c.kelas,
                        readOnly: true,
                      ),
                      CfieldProfil(
                        label: Ctext.profileEmail,
                        controller: c.emailC,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        validator: (v) =>
                            c.serverError('email') ?? AuthValidators.email(v),
                        onChanged: (_) => c.clearServerError('email'),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'NIS dan jurusan tidak dapat diubah dari aplikasi.',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.white70),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
            ProdileElevatedButton(),
          ],
        ),
      ),
    );
  }
}
