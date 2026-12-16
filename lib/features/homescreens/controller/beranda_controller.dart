import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/exceptions/kuis_tampilan.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/util/helpers/pesan_galat.dart';

class BerandaController extends GetxController {
  BerandaController(this._repository);

  final KuisRepository _repository;

  final daftarMapel = <MataPelajaran>[].obs;
  final daftarKuis = <Kuis>[].obs;
  final sedangMemuat = false.obs;
  final pesanGalat = RxnString();

  @override
  void onInit() {
    super.onInit();
    muat();
  }

  Future<void> muat() async {
    if (sedangMemuat.value) return;
    sedangMemuat.value = true;
    pesanGalat.value = null;

    try {
      final (mapel, kuis) = await (
        _repository.ambilDaftarMapel(),
        _repository.ambilDaftarKuis(),
      ).wait;

      daftarMapel.assignAll(mapel);
      daftarKuis.assignAll(
        [...kuis]..sort((a, b) => a.urutanTampil.compareTo(b.urutanTampil)),
      );
    } catch (e) {
      pesanGalat.value = pesanGalatDari(e);
    } finally {
      sedangMemuat.value = false;
    }
  }
}