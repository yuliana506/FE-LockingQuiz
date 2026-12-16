import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/profile/controller/profile_controller.dart';
import 'package:quizz_app/features/profile/ganti_password_screen.dart';
import 'package:quizz_app/features/profile/widgets/list_form.dart';
import 'package:quizz_app/util/auth/logout_dialog.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/constans/text_strings.dart';

class ListProfile extends StatelessWidget {
  const ListProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileController>();

    return SingleChildScrollView(
      child: Obx(
        () => Column(
          children: [
            ListForm(title: Ctext.profileNama, nama: c.nama),
            ListForm(title: Ctext.profileNis, nama: c.nis),
            ListForm(title: Ctext.profileJurusan, nama: c.kelas),
            ListForm(title: Ctext.profileEmail, nama: c.email),
            const SizedBox(height: 16),
             ListTile(
              leading: const Icon(Icons.lock_outline, color: Ccolors.primary),
              title: const Text('Ganti Password'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Get.to(() => const GantiPasswordScreens()),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Keluar', style: TextStyle(color: Colors.red)),
              onTap: konfirmasiLogout,
            ),
           
          ],
        ),
      ),
    );
  }
}
