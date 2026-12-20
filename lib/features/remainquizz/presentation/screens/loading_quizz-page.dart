import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/widgets/memulai_kuis_controller.dart';
import 'package:quizz_app/util/soundsApp/sound_manager.dart';
import 'package:quizz_app/util/widgets/app_buttons.dart';

class LoadingKuisPage extends StatelessWidget {
  const LoadingKuisPage({super.key, required this.kuis, this.kodeAkses});

  final Kuis kuis;
  final String? kodeAkses;

  @override
  Widget build(BuildContext context) {
    SoundManager.play('sounds/load.mp3');
    final controller = Get.put(
      MemulaiKuisController(Get.find<KuisRepository>(), kuis, kodeAkses),
    );

    return Obx(() {

      final memuat = controller.sedangMemuat.value;
      final bisaBatal = controller.bisaBatal.value;

      return PopScope(
        canPop: !memuat || bisaBatal,
        child: Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF9DABFF), Color(0xFF5E72EB)],
                  ),
                ),
              ),
              Image.asset(
                'assets/img/loading_quizz.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
              SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      children: [
                        Image.asset(
                          'assets/img/new_logo.png',
                          width: 110,
                          errorBuilder: (_, __, ___) => const Icon(
                            Icons.lock_outline,
                            size: 110,
                            color: Color(0xFFEEEEEE),
                          ),
                        ),
                        const SizedBox(height: 24),
                        if (memuat)
                          ..._bagianMemuat(context, controller)
                        else
                          ..._bagianGalat(context, controller),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  List<Widget> _bagianMemuat(
    BuildContext context,
    MemulaiKuisController controller,
  ) {
    return [
      Text(
        'Memuat Data...',
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
      const SizedBox(height: 32),
      TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: controller.lamaJeda,
        builder: (context, nilai, _) => ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: nilai,
            minHeight: 20,
            backgroundColor: const Color(0xFFEEEEEE),
            valueColor: const AlwaysStoppedAnimation(Color(0xFFFF9190)),
          ),
        ),
      ),
    ];
  }

  List<Widget> _bagianGalat(
    BuildContext context,
    MemulaiKuisController controller,
  ) {
    return [
      Text(
        controller.pesanGalat.value ?? 'Terjadi kesalahan. Coba lagi.',
        textAlign: TextAlign.center,
        style: Theme.of(
          context,
        ).textTheme.bodyLarge?.copyWith(color: Colors.white),
      ),
      const SizedBox(height: 24),
      SizedBox(
        width: double.infinity,
        child: CPrimarybutton(text: 'Coba lagi', onPressed: controller.mulai),
      ),
      TextButton(
        onPressed: () => Get.back(),
        child: const Text('Kembali', style: TextStyle(color: Colors.white)),
      ),
    ];
  }
}