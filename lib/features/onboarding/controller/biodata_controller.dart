// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:quizz_app/common/widgets/loader/loaders.dart';
// import 'package:quizz_app/features/onboarding/model/biodata_model.dart';
// import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart';
// import 'package:quizz_app/features/onboarding/validator/biodata_validators.dart';
// import 'package:quizz_app/util/connection/network_manager.dart';
// import 'package:quizz_app/util/popups/full_screens_loader.dart';

// /// Controller onboarding biodata:
// /// nama -> NIS -> jurusan -> tingkat -> kelas.
// ///
// /// Semua method simpan mengembalikan `true` kalau berhasil, jadi navigasi
// /// ke layar berikutnya diatur di halaman:
// ///   if (await controller.simpanNama()) Get.to(() => const NisScreen());
// class BiodataController extends GetxController {
//   static BiodataController get instance => Get.find();

//   final BiodataRepository _repo = BiodataRepository();
//   final localStorage = GetStorage();
//   static const _kBiodataId = 'biodata_id';

//   // Form
//   final namaController = TextEditingController();
//   final nisController = TextEditingController();
//   final namaFormKey = GlobalKey<FormState>();
//   final nisFormKey = GlobalKey<FormState>();

//   // State
//   final Rxn<BiodataModel> biodata = Rxn<BiodataModel>();
//   final RxBool isLoading = false.obs;

//   // Daftar pilihan
//   final RxList<JurusanModel> jurusanList = <JurusanModel>[].obs;
//   final RxList<TingkatModel> tingkatList = <TingkatModel>[].obs;
//   final RxList<KelasModel> kelasList = <KelasModel>[].obs;

//   // Pilihan yang sedang dipilih user
//   final Rxn<int> selectedJurusanId = Rxn<int>();
//   final Rxn<int> selectedTingkatId = Rxn<int>();
//   final Rxn<int> selectedKelasId = Rxn<int>();

//   int get progresPersen => biodata.value?.progresPersen ?? 0;
//   int get langkah => biodata.value?.langkah ?? 0;

//   int? get biodataId => biodata.value?.id ?? localStorage.read<int>(_kBiodataId);

//   @override
//   void onInit() {
//     super.onInit();
//     _pulihkan();
//   }

//   // Kalau user pernah mulai onboarding, ambil lagi datanya (diam-diam)
//   Future<void> _pulihkan() async {
//     final id = localStorage.read<int>(_kBiodataId);
//     if (id == null) return;
//     try {
//       final json = await _repo.show(id);
//       _terapkan(json);
//     } on ApiException catch (e) {
//       if (e.statusCode == 404) localStorage.remove(_kBiodataId);
//     } catch (_) {
//       // abaikan: user bisa mulai lagi dari tombol Mulai
//     }
//   }

//   // ---------- Helper ----------

//   void _terapkan(Map<String, dynamic> json) {
//     final data = BiodataModel.fromJson(json['data']);
//     biodata.value = data;
//     localStorage.write(_kBiodataId, data.id);

//     if (data.namaLengkap != null) namaController.text = data.namaLengkap!;
//     if (data.nis != null) nisController.text = data.nis!;
//     selectedJurusanId.value = data.jurusan?.id;
//     selectedTingkatId.value = data.tingkat?.id;
//     selectedKelasId.value = data.kelas?.id;
//   }

//   String _pesanError(Object e) {
//     if (e is ApiException) return e.displayMessage;
//     return e.toString().replaceFirst('Exception: ', '');
//   }

//   // Pastikan data siswa sudah dibuat di server; kalau belum, buat dulu.
//   Future<int> _idAtauBuat() async {
//     final id = biodataId;
//     if (id != null) return id;
//     final json = await _repo.mulai();
//     _terapkan(json);
//     return biodata.value!.id;
//   }

//   // Jalankan aksi simpan: cek internet, loading dialog, tangani error.
//   Future<bool> _proses(String pesan, Future<void> Function() aksi) async {
//     try {
//       final isConnected = await NetworkManager.instance.isConnected();
//       if (!isConnected) {
//         CLoaders.warningSnackbar(
//             title: 'no internet connection',
//             message: 'please check your internet');
//         return false;
//       }

//       // CfullScreenloader.openLoadingDialog(pesan, Cimage.animateLoader);
//       await aksi();
//       CfullScreenloader.stopLoading();
//       return true;
//     } catch (e) {
//       CfullScreenloader.stopLoading();
//       CLoaders.erorrSnackBar(title: 'Oh Snap', message: _pesanError(e));
//       return false;
//     }
//   }

//   // Muat daftar pilihan (tanpa dialog, pakai isLoading seperti fetchProfile)
//   Future<void> _muat(Future<void> Function() aksi) async {
//     try {
//       isLoading.value = true;
//       await aksi();
//     } catch (e) {
//       CLoaders.erorrSnackBar(title: 'Oh Snap', message: _pesanError(e));
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // ---------- Tombol "Mulai" ----------

//   Future<bool> mulai() => _proses('Menyiapkan data...', () async {
//         await _idAtauBuat();
//       });

//   // ---------- Langkah 1: nama ----------

//   Future<bool> simpanNama() async {
//     if (!namaFormKey.currentState!.validate()) return false;

//     return _proses('Menyimpan nama...', () async {
//       final id = await _idAtauBuat();
//       final json = await _repo.simpanNama(id, namaController.text.trim());
//       _terapkan(json);
//     });
//   }

//   // ---------- Langkah 2: NIS ----------

//   Future<bool> simpanNis() async {
//     if (!nisFormKey.currentState!.validate()) return false;

//     return _proses('Menyimpan NIS...', () async {
//       final id = await _idAtauBuat();
//       final json = await _repo.simpanNis(id, nisController.text.trim());
//       _terapkan(json);
//     });
//   }

//   // ---------- Langkah 3: jurusan ----------

//   Future<void> fetchJurusan() => _muat(() async {
//         final json = await _repo.fetchJurusan();
//         jurusanList.assignAll((json['data'] as List)
//             .map((e) => JurusanModel.fromJson(e as Map<String, dynamic>)));
//       });

//   void pilihJurusan(int id) => selectedJurusanId.value = id;

//   Future<bool> simpanJurusan() async {
//     final error = BiodataValidators.jurusan(selectedJurusanId.value);
//     if (error != null) {
//       CLoaders.warningSnackbar(title: 'Perhatian', message: error);
//       return false;
//     }

//     return _proses('Menyimpan jurusan...', () async {
//       final id = await _idAtauBuat();
//       final json = await _repo.simpanJurusan(id, selectedJurusanId.value!);
//       _terapkan(json);
//     });
//   }

//   // ---------- Langkah 4: tingkat ----------

//   Future<void> fetchTingkat() => _muat(() async {
//         final json = await _repo.fetchTingkat();
//         tingkatList.assignAll((json['data'] as List)
//             .map((e) => TingkatModel.fromJson(e as Map<String, dynamic>)));
//       });

//   void pilihTingkat(int id) => selectedTingkatId.value = id;

//   Future<bool> simpanTingkat() async {
//     final error = BiodataValidators.tingkat(selectedTingkatId.value);
//     if (error != null) {
//       CLoaders.warningSnackbar(title: 'Perhatian', message: error);
//       return false;
//     }

//     return _proses('Menyimpan tingkat kelas...', () async {
//       final id = await _idAtauBuat();
//       final json = await _repo.simpanTingkat(id, selectedTingkatId.value!);
//       _terapkan(json);
//     });
//   }

//   // ---------- Langkah 5: kelas (rombel) ----------

//   // Panggil setelah jurusan & tingkat tersimpan
//   Future<void> fetchKelas() => _muat(() async {
//         final id = await _idAtauBuat();
//         final json = await _repo.fetchKelas(id);
//         kelasList.assignAll((json['data'] as List)
//             .map((e) => KelasModel.fromJson(e as Map<String, dynamic>)));
//       });

//   void pilihKelas(int id) => selectedKelasId.value = id;

//   Future<bool> simpanKelas() async {
//     final error = BiodataValidators.kelas(selectedKelasId.value);
//     if (error != null) {
//       CLoaders.warningSnackbar(title: 'Perhatian', message: error);
//       return false;
//     }

//     return _proses('Menyimpan kelas...', () async {
//       final id = await _idAtauBuat();
//       final json = await _repo.simpanKelas(id, selectedKelasId.value!);
//       _terapkan(json);
//     });
//   }

//   @override
//   void onClose() {
//     namaController.dispose();
//     nisController.dispose();
//     super.onClose();
//   }
// }