import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/exceptions/kuis_tampilan.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/util/helpers/pesan_galat.dart';

/// Daftar kuis untuk satu mata pelajaran.
class DaftarKuisController extends GetxController {
  DaftarKuisController(this._repository, this.mataPelajaran);

  final KuisRepository _repository;
  final String mataPelajaran;

  final daftarKuis = <Kuis>[].obs;
  final sedangMemuat = true.obs;
  final pesanGalat = RxnString();

  @override
  void onInit() {
    super.onInit();
    muat();
  }

  Future<void> muat() async {
    pesanGalat.value = null;
    try {
      final hasil = await _repository.ambilDaftarKuis(
        mataPelajaran: mataPelajaran,
      );
      if (isClosed) return;
      daftarKuis.assignAll(
        [...hasil]..sort((a, b) => a.urutanTampil.compareTo(b.urutanTampil)),
      );
    } catch (e) {
      if (isClosed) return;
      pesanGalat.value = pesanGalatDari(e);
    } finally {
      if (!isClosed) sedangMemuat.value = false;
    }
  }
}