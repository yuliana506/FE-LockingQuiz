import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/features/remainquizz/presentation/arguments/argumen_pengerjaan.dart';
import 'package:quizz_app/features/remainquizz/presentation/controllers/pengerjaan_controller.dart';

class QuizBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => PengerjaanController(
        Get.find<KuisRepository>(),
        Get.arguments as ArgumenPengerjaan,
      ),
    );
  }
}