import 'package:get/get.dart';
import 'package:quizz_app/features/homescreens/controller/beranda_controller.dart';
import 'package:quizz_app/features/onboarding/controller/onboardingcontroller/onboarding_controller.dart';
import 'package:quizz_app/features/remainquizz/data/datasources/kuis_data_source.dart';
import 'package:quizz_app/features/remainquizz/data/datasources/kuis_remote_data_source.dart';
import 'package:quizz_app/features/remainquizz/data/repositories/kuis_repository_impl.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/util/security/pelapor_pelanggar.dart';

class GeneralBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(OnboardingController());
    // Kuis
    Get.lazyPut<KuisDataSource>(() => KuisRemoteDataSource(), fenix: true);
    Get.lazyPut<KuisRepository>(
      () => KuisRepositoryImpl(Get.find<KuisDataSource>()),
      fenix: true,
    );
    Get.lazyPut(
      () => BerandaController(Get.find<KuisRepository>()),
      fenix: true,
    );
    Get.lazyPut(() => PelaporPelanggaran(Get.find<KuisRepository>()), fenix: true);
  }
}
