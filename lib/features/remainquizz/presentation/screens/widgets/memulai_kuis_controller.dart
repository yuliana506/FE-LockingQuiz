import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/exceptions/kuis_exception.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/features/remainquizz/presentation/arguments/argumen_pengerjaan.dart';
import 'package:quizz_app/util/helpers/pesan_galat.dart';
import 'package:quizz_app/util/routes/app_routes.dart';
import 'package:quizz_app/util/soundsApp/sound_manager.dart';

/// Memulai percobaan dan memuat soal sebelum halaman kuis dibuka.
class MemulaiKuisController extends GetxController {
  MemulaiKuisController(this._repository, this.kuis, this.kodeAkses);

  final KuisRepository _repository;
  final Kuis kuis;
  final String? kodeAkses;

  final sedangMemuat = true.obs;
  final pesanGalat = RxnString();
  final bisaBatal = false.obs;

  Duration get lamaJeda => Duration(seconds: kuis.sedangDikerjakan ? 2 : 8);

  @override
  void onInit() {
    super.onInit();
    mulai(denganJeda: true);
  }

  Future<void> mulai({bool denganJeda = false}) async {
    
    sedangMemuat.value = true;
    pesanGalat.value = null;

    try {
      // Jeda singkat supaya layar sempat terbaca. Percobaan baru dimulai
      // sesudahnya, jadi waktu siswa tidak terpakai oleh jeda ini.
      if (denganJeda) {
        bisaBatal.value = true;
        await Future.delayed(lamaJeda);
      }
      if (isClosed) return;
      bisaBatal.value = false;

      final percobaanId = await _repository.mulaiPercobaan(
        kuis.id,
        kodeAkses: kodeAkses,
      );
      final sesi = await _repository.ambilSesiPengerjaan(percobaanId);
      if (isClosed) return;

      Get.offNamed(
        Routes.quiz,
        arguments: ArgumenPengerjaan(
          kuis: kuis,
          percobaanId: percobaanId,
          sesiAwal: sesi,
        ),
      );
    } on PercobaanSudahSelesaiException catch (e) {
      if (!isClosed) Get.offNamed(Routes.result, arguments: e.hasil);
    } catch (e) {
      if (isClosed) return;
      pesanGalat.value = pesanGalatDari(e);
      sedangMemuat.value = false;
    }
  }
}
