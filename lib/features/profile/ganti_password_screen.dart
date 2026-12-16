import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/profile/controller/ganti_password_controller.dart';
import 'package:quizz_app/features/profile/widgets/cfield_profile.dart';
import 'package:quizz_app/features/register/validators/auth_validators.dart';
import 'package:quizz_app/util/constans/colors.dart';

class GantiPasswordScreens extends StatelessWidget {
  const GantiPasswordScreens({super.key});

  Widget _mata(RxBool hide) => IconButton(
    onPressed: () => hide.value = !hide.value,
    icon: Icon(
      hide.value ? Icons.visibility_off_outlined : Icons.visibility_outlined,
      color: Colors.white70,
      size: 20,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final c = Get.put(GantiPasswordController());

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
                    'Ganti Password',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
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
                  key: c.formKey,
                  child: Column(
                    children: [
                      const SizedBox(height: 24),
                      Obx(
                        () => CfieldProfil(
                          label: 'Password Lama',
                          controller: c.lama,
                          obscureText: c.hideLama.value,
                          suffixIcon: _mata(c.hideLama),
                          textInputAction: TextInputAction.next,
                          validator: (v) =>
                              c.serverError('password_lama') ??
                              AuthValidators.passwordLogin(v),
                          onChanged: (_) => c.clearServerError('password_lama'),
                        ),
                      ),
                      Obx(
                        () => CfieldProfil(
                          label: 'Password Baru',
                          controller: c.baru,
                          obscureText: c.hideBaru.value,
                          suffixIcon: _mata(c.hideBaru),
                          textInputAction: TextInputAction.next,
                          validator: (v) =>
                              c.serverError('password') ??
                              AuthValidators.password(v),
                          onChanged: (_) => c.clearServerError('password'),
                        ),
                      ),
                      Obx(
                        () => CfieldProfil(
                          label: 'Konfirmasi Password Baru',
                          controller: c.konfirmasi,
                          obscureText: c.hideKonfirmasi.value,
                          suffixIcon: _mata(c.hideKonfirmasi),
                          textInputAction: TextInputAction.done,
                          validator: (v) => AuthValidators.konfirmasiPassword(
                            v,
                            c.baru.text,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: c.isLoading.value ? null : c.simpan,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Ccolors.secondary,
                      disabledBackgroundColor: Ccolors.secondary.withValues(alpha: 0.6),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: c.isLoading.value
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'Simpan',
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}