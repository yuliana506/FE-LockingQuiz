import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/hasi_kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/exceptions/kuis_exception.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/features/remainquizz/presentation/arguments/argumen_pembahasan.dart';
import 'package:quizz_app/util/helpers/pesan_galat.dart';

class PembahasanController extends GetxController {
  PembahasanController(this._repository, ArgumenPembahasan argumen)
    : percobaanId = argumen.percobaanId,
      kuis = argumen.kuis;

  final KuisRepository _repository;
  final int percobaanId;
  final Kuis kuis;

  final sedangMemuat = true.obs;
  final pesanGalat = RxnString();
  final pembahasan = Rxn<Pembahasan>();

  final indeksSoal = 0.obs;
  final pengguliranNomor = ScrollController();

  List<SoalPembahasan> get daftarSoal =>
      pembahasan.value?.daftarSoal ?? const [];
  int get jumlahSoal => daftarSoal.length;
  SoalPembahasan get soalAktif => daftarSoal[indeksSoal.value];
  bool get soalPertama => indeksSoal.value == 0;
  bool get soalTerakhir => indeksSoal.value == jumlahSoal - 1;

  String get keteranganDurasi {
    final durasi = kuis.durasi;
    return durasi == null ? 'Tanpa batas' : '${durasi.inMinutes} menit';
  }

  @override
  void onInit() {
    super.onInit();
    muat();
  }

  Future<void> muat() async {
    sedangMemuat.value = true;
    pesanGalat.value = null;
    try {
      pembahasan.value = await _repository.ambilPembahasan(percobaanId);
    } on PembahasanBelumTerbukaException catch (e) {
      final dibuka = e.dibukaPada;
      pesanGalat.value = dibuka == null
          ? e.pesan
          : '${e.pesan}\nDibuka pada ${_formatWaktu(dibuka)}.';
    } catch (e) {
      pesanGalat.value = pesanGalatDari(e);
    } finally {
      sedangMemuat.value = false;
    }
  }

  // ------------------------------------------------------------- navigasi

  void pindahKeSoal(int indeks) {
    if (indeks < 0 || indeks >= jumlahSoal) return;
    indeksSoal.value = indeks;
    _gulirKeNomorAktif();
  }

  void soalBerikutnya() => pindahKeSoal(indeksSoal.value + 1);
  void soalSebelumnya() => pindahKeSoal(indeksSoal.value - 1);

  void _gulirKeNomorAktif() {
    if (!pengguliranNomor.hasClients) return;

    final tujuan = (indeksSoal.value - 2) * 49.0;
    pengguliranNomor.animateTo(
      tujuan.clamp(0.0, pengguliranNomor.position.maxScrollExtent),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  String _formatWaktu(DateTime waktu) {
    String dua(int n) => n.toString().padLeft(2, '0');
    return '${dua(waktu.day)}/${dua(waktu.month)}/${waktu.year} '
        '${dua(waktu.hour)}:${dua(waktu.minute)}';
  }

  @override
  void onClose() {
    pengguliranNomor.dispose();
    super.onClose();
  }
}