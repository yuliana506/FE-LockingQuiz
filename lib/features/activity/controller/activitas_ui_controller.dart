import 'package:get/get.dart';
import 'package:quizz_app/common/widgets/loader/loaders.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/riwayat_kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/features/remainquizz/presentation/arguments/argumen_pembahasan.dart';
import 'package:quizz_app/features/remainquizz/presentation/arguments/argumen_pengerjaan.dart';
import 'package:quizz_app/util/helpers/pesan_galat.dart';
import 'package:quizz_app/util/routes/app_routes.dart';

class AktivitasUiController extends GetxController {
  AktivitasUiController(this._repository);

  final KuisRepository _repository;

  final tabTerpilih = 0.obs;
  final daftarRiwayat = <RiwayatKuis>[].obs;
  final sedangMemuat = false.obs;
  final pesanGalat = RxnString();

  /// Satu kartu per kuis, diambil dari percobaan terbaru.
  List<RiwayatKuis> get daftarTampil {
    final berlangsung = tabTerpilih.value == 1;
    final sudahAda = <int>{};
    return daftarRiwayat
        .where((r) => r.berlangsung == berlangsung && sudahAda.add(r.kuisId))
        .toList();
  }

  Future<void> muat() async {
    if (sedangMemuat.value) return;
    sedangMemuat.value = true;
    pesanGalat.value = null;
    try {
      daftarRiwayat.assignAll(await _repository.ambilRiwayat());
    } catch (e) {
      pesanGalat.value = pesanGalatDari(e);
    } finally {
      sedangMemuat.value = false;
    }
  }

  Future<void> pilihRiwayat(RiwayatKuis riwayat) async {
    if (riwayat.berlangsung) {
      await Get.toNamed(
        Routes.quiz,
        arguments: ArgumenPengerjaan(
          kuis: riwayat.keKuis(),
          percobaanId: riwayat.percobaanId,
        ),
      );
      await muat();
    } else if (riwayat.bisaDibahas) {
      await Get.toNamed(
      Routes.review,
      arguments: ArgumenPembahasan(
        percobaanId: riwayat.percobaanId,
        kuis: riwayat.keKuis(),
      ),
    );
    } else {
      CLoaders.erorrSnackBar(
        title: 'Pembahasan belum dibuka',
        message: 'Tunggu sampai jadwal kuis berakhir.',
      );
    }
  }
}