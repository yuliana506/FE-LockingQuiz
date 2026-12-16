import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:quizz_app/common/widgets/loader/loaders.dart';
import 'package:quizz_app/features/login/screens/login_screens.dart';
import 'package:quizz_app/features/onboarding/model/biodata_model.dart';
import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart';
import 'package:quizz_app/features/onboarding/validator/biodata_validators.dart';
import 'package:quizz_app/util/soundsApp/sound_manager.dart';

/// Langkah onboarding (index PageView):
/// 0 nama -> 1 NIS -> 2 jurusan -> 3 tingkat (X/XI/XII) -> 4 rombel -> 5 selesai
///
/// Langkah 0-4 disimpan ke server lewat BiodataRepository setiap kali
/// user menekan "Selanjutnya".
class OnboardingController extends GetxController {
  static OnboardingController get instance => Get.find();

  final BiodataRepository _repo = BiodataRepository();
  final GetStorage _storage = GetStorage();
  static const _kBiodataId = 'biodata_id';

  final PageController pageController = PageController();

  final int totalLangkah = 6;
  var mulailangkah = 0.obs;

  // Nilai teks (dipakai layar yang sudah ada)
  var nama = ''.obs;
  var nis = ''.obs;
  var pilihKelas = ''.obs; // tingkat: X / XI / XII
  var pilihJurusan = ''.obs;
  var pilihSubKelas = ''.obs; // rombel: X Perbankan 1, dst.

  final namaController = TextEditingController();
  final nisController = TextEditingController();

  // Form key untuk validasi
  final namaFormKey = GlobalKey<FormState>();
  final nisFormKey = GlobalKey<FormState>();

  // State server
  final Rxn<BiodataModel> biodata = Rxn<BiodataModel>();
  final RxBool isSaving = false.obs; // sedang menyimpan ke server
  final RxBool isLoading = false.obs; // sedang memuat daftar pilihan

  // Daftar pilihan dari server
  final RxList<JurusanModel> jurusanList = <JurusanModel>[].obs;
  final RxList<TingkatModel> tingkatList = <TingkatModel>[].obs;
  final RxList<KelasModel> kelasList = <KelasModel>[].obs;

  // ID pilihan user
  final Rxn<int> selectedJurusanId = Rxn<int>();
  final Rxn<int> selectedTingkatId = Rxn<int>();
  final Rxn<int> selectedKelasId = Rxn<int>();

  int? get biodataId => biodata.value?.id ?? _storage.read<int>(_kBiodataId);

  @override
  void onInit() {
    super.onInit();
    fetchJurusan();
    fetchTingkat();
    _pulihkan();
  }

  @override
  void onClose() {
    super.onClose();
    pageController.dispose();
    namaController.dispose();
    nisController.dispose();
  }

  // getter hitung persentase progress bar dinamis
  double get progressValue => mulailangkah.value / (totalLangkah - 1);

  // getter presentase
  String get progresssPercentText => '${(progressValue * 100).toInt()}%';

  // ---------- Helper ----------

  // Kalau user pernah mulai onboarding, isi ulang field-nya (diam-diam)
  Future<void> _pulihkan() async {
    final id = _storage.read<int>(_kBiodataId);
    if (id == null) return;
    try {
      _terapkan(await _repo.show(id));
    } on ApiException catch (e) {
      if (e.statusCode == 404) _storage.remove(_kBiodataId);
    } catch (_) {
      // abaikan: data dibuat baru saat user menyimpan langkah pertama
    }
  }

  // Terapkan response server ke state
  void _terapkan(Map<String, dynamic> json) {
    final data = BiodataModel.fromJson(json['data']);
    biodata.value = data;
    _storage.write(_kBiodataId, data.id);

    if (data.namaLengkap != null) {
      nama.value = data.namaLengkap!;
      namaController.text = data.namaLengkap!;
    }
    if (data.nis != null) {
      nis.value = data.nis!;
      nisController.text = data.nis!;
    }
    if (data.jurusan != null) {
      selectedJurusanId.value = data.jurusan!.id;
      pilihJurusan.value = data.jurusan!.label;
    }
    if (data.tingkat != null) {
      selectedTingkatId.value = data.tingkat!.id;
      pilihKelas.value = data.tingkat!.label;
    }
    // Kelas bisa direset server kalau jurusan/tingkat berubah
    selectedKelasId.value = data.kelas?.id;
    pilihSubKelas.value = data.kelas?.label ?? '';
  }

  String _pesanError(Object e) {
    if (e is ApiException) return e.displayMessage;
    if (e is SocketException || e is http.ClientException) {
      return 'Tidak ada koneksi internet. Periksa jaringanmu lalu coba lagi.';
    }
    if (e is TimeoutException) {
      return 'Server terlalu lama merespons. Coba lagi.';
    }
    return e.toString().replaceFirst('Exception: ', '');
  }

  // Pastikan data siswa sudah ada di server; kalau belum, buat dulu.
  Future<int> _idAtauBuat() async {
    final id = biodataId;
    if (id != null) return id;
    _terapkan(await _repo.mulai());
    return biodata.value!.id;
  }

  // Jalankan aksi simpan, tangani error dengan snackbar.
  Future<bool> _proses(Future<void> Function() aksi) async {
    try {
      isSaving.value = true;
      await aksi();
      return true;
    } catch (e) {
      CLoaders.erorrSnackBar(title: 'Oh Snap', message: _pesanError(e));
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  // Muat daftar pilihan
  Future<void> _muat(Future<void> Function() aksi) async {
    try {
      isLoading.value = true;
      await aksi();
    } catch (e) {
      CLoaders.erorrSnackBar(title: 'Oh Snap', message: _pesanError(e));
    } finally {
      isLoading.value = false;
    }
  }

  bool _tolakKalau(String? error) {
    if (error == null) return false;
    CLoaders.erorrSnackBar(title: 'Perhatian', message: error);
    return true;
  }

  // ---------- Daftar pilihan ----------

  Future<void> fetchJurusan() => _muat(() async {
        final json = await _repo.fetchJurusan();
        jurusanList.assignAll((json['data'] as List)
            .map((e) => JurusanModel.fromJson(e as Map<String, dynamic>)));
      });

  Future<void> fetchTingkat() => _muat(() async {
        final json = await _repo.fetchTingkat();
        tingkatList.assignAll((json['data'] as List)
            .map((e) => TingkatModel.fromJson(e as Map<String, dynamic>)));
      });

  // Dipanggil otomatis saat masuk langkah 4 (setelah jurusan & tingkat tersimpan)
  Future<void> fetchKelas() => _muat(() async {
        final id = await _idAtauBuat();
        final json = await _repo.fetchKelas(id);
        kelasList.assignAll((json['data'] as List)
            .map((e) => KelasModel.fromJson(e as Map<String, dynamic>)));
      });

  // ---------- Dipanggil layar pilihan saat user memilih ----------

  void pilihJurusanItem(JurusanModel j) {
    if (selectedJurusanId.value != j.id) _resetKelas();
    selectedJurusanId.value = j.id;
    pilihJurusan.value = j.nama;
  }

  void pilihTingkatItem(TingkatModel t) {
    if (selectedTingkatId.value != t.id) _resetKelas();
    selectedTingkatId.value = t.id;
    pilihKelas.value = t.romawi;
  }

  void pilihKelasItem(KelasModel k) {
    selectedKelasId.value = k.id;
    pilihSubKelas.value = k.nama;
  }

  // Rombel lama tidak berlaku lagi kalau jurusan/tingkat diganti
  void _resetKelas() {
    selectedKelasId.value = null;
    pilihSubKelas.value = '';
    kelasList.clear();
  }

  // ---------- Simpan per langkah ----------

  Future<bool> _simpanLangkah(int langkah) async {
    switch (langkah) {
      case 0:
        if (!(namaFormKey.currentState?.validate() ?? false)) return false;
        return _proses(() async {
          final id = await _idAtauBuat();
          _terapkan(await _repo.simpanNama(id, namaController.text.trim()));
        });

      case 1:
        if (!(nisFormKey.currentState?.validate() ?? false)) return false;
        return _proses(() async {
          final id = await _idAtauBuat();
          _terapkan(await _repo.simpanNis(id, nisController.text.trim()));
        });

      case 2:
        if (_tolakKalau(BiodataValidators.jurusan(selectedJurusanId.value))) {
          return false;
        }
        return _proses(() async {
          final id = await _idAtauBuat();
          _terapkan(await _repo.simpanJurusan(id, selectedJurusanId.value!));
        });

      case 3:
        if (_tolakKalau(BiodataValidators.tingkat(selectedTingkatId.value))) {
          return false;
        }
        return _proses(() async {
          final id = await _idAtauBuat();
          _terapkan(await _repo.simpanTingkat(id, selectedTingkatId.value!));
        });

      case 4:
        if (_tolakKalau(BiodataValidators.kelas(selectedKelasId.value))) {
          return false;
        }
        return _proses(() async {
          final id = await _idAtauBuat();
          _terapkan(await _repo.simpanKelas(id, selectedKelasId.value!));
        });

      default:
        return true;
    }
  }

  // fungsi halaman selanjutnya
  Future<void> nextPage() async {
    if (isSaving.value) return; // cegah tap ganda
    SoundManager.play('sounds/ui_sounds.mp3');

    if (mulailangkah.value == totalLangkah - 1) {
      completedOnboarding();
      return;
    }

    final berhasil = await _simpanLangkah(mulailangkah.value);
    if (!berhasil) return;

   

    mulailangkah.value++;
    pageController.animateToPage(
      mulailangkah.value,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );

    // Daftar rombel bergantung pada jurusan & tingkat yang baru disimpan
    if (mulailangkah.value == 4) fetchKelas();
  }

  void previousPage() {
    if (mulailangkah.value > 0) {
      mulailangkah.value--;
      pageController.animateToPage(
        mulailangkah.value,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Get.back();
    }
  }

  // onboarding selesai
  void completedOnboarding() {
    
    if (biodata.value?.biodataLengkap != true) {
      CLoaders.erorrSnackBar(
        title: 'Perhatian',
        message: 'Biodata belum lengkap, lengkapi semua langkah dulu.',
      );
      return;
    }

    _storage.write('isOnBoardingDone', true);

    // id dipakai nanti untuk menghubungkan biodata ke akun saat register
    _storage.write('biodata', {
      'id': biodataId,
      'nama': nama.value,
      'nis': nis.value,
      'jurusan': pilihJurusan.value,
      'kelas': pilihKelas.value,
      'subKelas': pilihSubKelas.value,
    });

    CLoaders.successSnackBar(
      title: 'Berhasil',
      message: 'Data berhasil disimpan',
    );

    Get.offAll(() => const LoginScreens());
  }
}