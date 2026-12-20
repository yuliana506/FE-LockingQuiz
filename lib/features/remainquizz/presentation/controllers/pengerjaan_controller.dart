import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/common/widgets/loader/loaders.dart';
import 'package:quizz_app/features/onboarding/repository/biodata_repository.dart'
    show ApiException;
import 'package:quizz_app/features/pelanggaran/screens/terkunci_page.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/hasi_kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/pelanggaran.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/pengerjaan.dart';
import 'package:quizz_app/features/remainquizz/domain/exceptions/kuis_exception.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';
import 'package:quizz_app/features/remainquizz/presentation/arguments/argumen_pengerjaan.dart';
import 'package:quizz_app/util/routes/app_routes.dart';
import 'package:quizz_app/util/security/deteksi_pelanggaran.dart';
import 'package:quizz_app/util/security/keamanan_layar.dart';
import 'package:quizz_app/util/security/pelapor_pelanggar.dart';
import 'package:quizz_app/util/security/sirene_peringatan.dart';
import 'package:quizz_app/util/widgets/confirm_dialog.dart';

/// memeriksa: menunggu server, teguran: dialog, terakhir: layar merah + sirene.
enum TingkatPeringatan { memeriksa, teguran, terakhir }

class PengerjaanController extends GetxController with WidgetsBindingObserver {
  PengerjaanController(this._repository, ArgumenPengerjaan argumen)
    : kuis = argumen.kuis,
      percobaanId = argumen.percobaanId,
      _sesiAwal = argumen.sesiAwal;

  final KuisRepository _repository;
  final Kuis kuis;
  final int percobaanId;
  SesiPengerjaan? _sesiAwal;

  // Status layar
  final sedangMemuat = true.obs;
  final pesanGalat = RxnString();
  final sedangMengumpulkan = false.obs;

  // Isi kuis
  List<Soal> daftarSoal = [];
  final indeksSoal = 0.obs;

  /// Jawaban siswa: indeks soal -> id pilihan.
  final jawaban = <int, int>{}.obs;

  /// Tanda ragu-ragu hanya tersimpan di HP, tidak dikirim ke server.
  final tandai = <int>{}.obs;

  /// Sisa waktu dari server. Null berarti kuis tanpa batas waktu.
  final sisaWaktu = Rxn<Duration>();

  final pengguliranNomor = ScrollController();

  final layarDipin = false.obs;

  /// Tidak null berarti layar peringatan sedang tampil.
  final peringatan = Rxn<JenisPelanggaran>();
  final hitungMundur = 0.obs;
  final tingkat = TingkatPeringatan.memeriksa.obs;
  int _urutan = 0;
  DateTime? _pelanggaranTerakhir;
  final _sirene = SirenePeringatan();
  Timer? _timerMengerti;
  Worker? _pantauStatus;
  Timer? _cekPin;
  Timer? _pewaktu;
  DateTime? _batasWaktu;
  DateTime _cobaLagiSetelah = DateTime.fromMillisecondsSinceEpoch(0);
  bool sudahSelesai = false;
  DateTime _laporPelanggaranSetelah = DateTime.fromMillisecondsSinceEpoch(0);
  bool _sedangLaporPelanggaran = false;

  /// Jawaban yang belum berhasil dikirim: id soal -> id pilihan (null = hapus jawaban).
  final Map<int, int?> _antreanJawaban = {};
  Future<void> _rantaiPenyimpanan = Future.value();

  late final _deteksi = DeteksiPelanggaran(_laporPelanggaran);

  Future<void> _laporPelanggaran(JenisPelanggaran jenis) async {
    if (sudahSelesai) return;
    final pelapor = Get.find<PelaporPelanggaran>();

    // Kejadian beruntun dihitung satu, jadi tampilannya tidak diubah.
    final sekarang = DateTime.now();
    final sebelumnya = _pelanggaranTerakhir;
    if (sebelumnya != null &&
        sekarang.difference(sebelumnya) < const Duration(seconds: 3)) {
      unawaited(pelapor.lapor(percobaanId, jenis));
      return;
    }
    _pelanggaranTerakhir = sekarang;

    final urutan = ++_urutan;
    final statusLama = pelapor.status.value;
    _timerMengerti?.cancel();
    unawaited(_sirene.hentikan());
    tingkat.value = TingkatPeringatan.memeriksa;
    peringatan.value = jenis;
    // Tutup "Semua Soal" atau dialog supaya peringatan terlihat.
    Get.until((route) => route.settings.name == Routes.quiz);

    await pelapor
        .lapor(percobaanId, jenis)
        .timeout(const Duration(seconds: 3), onTimeout: () {});
    if (urutan != _urutan || sudahSelesai || isClosed) return;

    final status = pelapor.status.value;
    // Tanpa jawaban baru dari server, anggap ini peringatan terakhir.
    final baru = status != null && !identical(status, statusLama);

    if (baru && status.terkunci) {
      _hentikanPeringatan();
      _keHalamanTerkunci();
    } else if (baru && status.jumlah < status.maksimal - 1) {
      tingkat.value = TingkatPeringatan.teguran;
      hitungMundur.value = 0;
    } else {
      _bunyikanPeringatanTerakhir();
    }
  }

  void _bunyikanPeringatanTerakhir() {
    tingkat.value = TingkatPeringatan.terakhir;
    unawaited(_sirene.bunyikan());

    hitungMundur.value = 5;
    _timerMengerti?.cancel();
    _timerMengerti = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (--hitungMundur.value <= 0) timer.cancel();
    });
  }

  void _hentikanPeringatan() {
    _urutan++;
    _timerMengerti?.cancel();
    peringatan.value = null;
    unawaited(_sirene.hentikan());
  }

  void tutupPeringatan() {
    if (hitungMundur.value > 0) return;
    final terkunci =
        Get.find<PelaporPelanggaran>().status.value?.terkunci == true;
    _hentikanPeringatan();
    if (terkunci) _keHalamanTerkunci();
  }

  void _keHalamanTerkunci() {
    if (sudahSelesai) return;
    sudahSelesai = true; // hentikan pelaporan dan pewaktu di halaman kuis
    _pewaktu?.cancel();
    _cekPin?.cancel();
    final status = Get.find<PelaporPelanggaran>().status.value;
    Get.off(
      () => TerkunciPage(
        judulKuis: kuis.judul,
        jumlah: status?.jumlah ?? 0,
        maksimal: status?.maksimal ?? 0,
      ),
    );
  }

  Soal get soalAktif => daftarSoal[indeksSoal.value];
  int get jumlahSoal => daftarSoal.length;
  bool get soalPertama => indeksSoal.value == 0;
  bool get soalTerakhir => indeksSoal.value == jumlahSoal - 1;
  int get jumlahBelumDijawab => jumlahSoal - jawaban.length;

  String get keteranganDurasi {
    final durasi = kuis.durasi;
    return durasi == null ? 'Tanpa batas waktu' : '${durasi.inMinutes} menit';
  }

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_mulaiSematan());
    final pelapor = Get.find<PelaporPelanggaran>();
    pelapor.status.value = null; // buang status dari kuis sebelumnya
    _pantauStatus = ever(pelapor.status, (status) {
      if (status?.terkunci == true &&
          !sudahSelesai &&
          peringatan.value == null) {
        _keHalamanTerkunci();
      }
    });
    unawaited(_deteksi.mulai());
    unawaited(Get.find<PelaporPelanggaran>().kirimAntrean());
    muatSoal();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _deteksi.perubahanStatus(state);
    if (state == AppLifecycleState.resumed) {
      perbaruiSisaWaktu();
      unawaited(KeamananLayar.kosongkanClipboard());
    }
  }

  // -------------------------------------------------------------- sematan

  Future<void> aktifkanSematan() async {
    if (sudahSelesai) return;
    await KeamananLayar.mulaiPin();
  }

  Future<void> _mulaiSematan() async {
    await KeamananLayar.mulaiSesi();
    if (isClosed || sudahSelesai) return;
    _cekPin = Timer.periodic(const Duration(seconds: 1), (_) => _periksaPin());
  }

  Future<void> _periksaPin() async {
    final dipin = await KeamananLayar.sedangDipin();
    if (sudahSelesai || isClosed || dipin == layarDipin.value) return;

    layarDipin.value = dipin;
    _deteksi.abaikanFokus(!dipin);

    if (!dipin) {
      _deteksi.sematanDilepas();
      // Tutup "Semua Soal" atau dialog supaya soal tidak terlihat.
      Get.until((route) => route.settings.name == Routes.quiz);
    }
  }

  // ---------------------------------------------------------------- memuat

  Future<void> muatSoal() async {
    sedangMemuat.value = true;
    pesanGalat.value = null;
    try {
      final sesi = _sesiAwal ?? await _repository.ambilSesiPengerjaan(percobaanId);
      _sesiAwal = null;
      daftarSoal = sesi.daftarSoal;

      jawaban.clear();
      for (var i = 0; i < daftarSoal.length; i++) {
        final tersimpan = daftarSoal[i].idPilihanTerpilih;
        if (tersimpan != null) jawaban[i] = tersimpan;
      }

      _mulaiPewaktu(sesi.sisaWaktu);
    } on PercobaanSudahSelesaiException catch (e) {
      _keHalamanHasil(e.hasil);
    } on ApiException catch (e) {
      if (e.statusCode == 423) {
        _keHalamanTerkunci();
      } else {
        pesanGalat.value = _pesanGalat(e);
      }
    } catch (e) {
      pesanGalat.value = _pesanGalat(e);
    } finally {
      sedangMemuat.value = false;
    }
  }

  // ----------------------------------------------------------------- waktu

  void _mulaiPewaktu(Duration? sisa) {
    _pewaktu?.cancel();
    sisaWaktu.value = sisa;

    if (sisa == null) {
      _batasWaktu = null;
      return;
    }

    _batasWaktu = DateTime.now().add(sisa);
    _pewaktu = Timer.periodic(
      const Duration(seconds: 1),
      (_) => perbaruiSisaWaktu(),
    );
  }

  void perbaruiSisaWaktu() {
    final batas = _batasWaktu;
    if (sudahSelesai || batas == null) return;

    final sisa = batas.difference(DateTime.now());
    if (sisa > Duration.zero) {
      sisaWaktu.value = Duration(seconds: (sisa.inMilliseconds / 1000).ceil());
      return;
    }

    sisaWaktu.value = Duration.zero;

    // Waktu habis: kumpulkan otomatis. Kalau gagal (mis. offline), coba lagi tiap 5 detik.
    if (sedangMengumpulkan.value ||
        DateTime.now().isBefore(_cobaLagiSetelah)) {
      return;
    }
    _cobaLagiSetelah = DateTime.now().add(const Duration(seconds: 5));
    unawaited(kumpulkanJawaban(otomatis: true));
  }

  // --------------------------------------------------------------- jawaban

  void pilihJawaban(int pilihanId) {
    if (sudahSelesai) return;

    final indeks = indeksSoal.value;
    if (jawaban[indeks] == pilihanId) return;

    jawaban[indeks] = pilihanId;
    _antreanJawaban[soalAktif.id] = pilihanId;
    unawaited(_tuntaskanPenyimpanan());
  }

  void tandaiRaguRagu() {
    final indeks = indeksSoal.value;
    tandai.contains(indeks) ? tandai.remove(indeks) : tandai.add(indeks);
  }

  /// Semua pengiriman lewat satu rantai supaya urutannya tidak tertukar.
  Future<void> _tuntaskanPenyimpanan() {
    _rantaiPenyimpanan = _rantaiPenyimpanan.then((_) => _kirimAntrean());
    return _rantaiPenyimpanan;
  }

  Future<void> _kirimAntrean() async {
    for (final soalId in _antreanJawaban.keys.toList()) {
      if (!_antreanJawaban.containsKey(soalId)) continue;
      final pilihanId = _antreanJawaban[soalId];

      try {
        await _repository.simpanJawaban(
          percobaanId,
          soalId: soalId,
          pilihanId: pilihanId,
        );
        // Dihapus hanya kalau siswa belum mengganti jawaban selama pengiriman.
        if (_antreanJawaban.containsKey(soalId) &&
            _antreanJawaban[soalId] == pilihanId) {
          _antreanJawaban.remove(soalId);
        }
      } on ApiException catch (e) {
        if (e.statusCode == 422) {
          // Jawaban ini tidak akan pernah diterima. Mungkin waktu sudah habis.
          _antreanJawaban.remove(soalId);
          await _periksaApakahSudahSelesai();
          return;
        }
        if (e.statusCode == 423) {
          await AlertService.instance.bunyiTerkunci();
          CLoaders.erorrSnackBar(title: 'Akun terkunci', message: e.displayMessage);
        }
        return; // 401, 5xx, dan lainnya: jawaban tetap di antrean, dicoba lagi nanti
      } catch (_) {
        return; // jaringan putus: berhenti, jangan menunggu timeout berkali-kali
      }
    }
  }

  /// Dipakai ketika penyimpanan ditolak 422. Hasil hanya ada kalau percobaan memang sudah selesai.
  Future<void> _periksaApakahSudahSelesai() async {
    try {
      _keHalamanHasil(await _repository.ambilHasil(percobaanId));
    } catch (_) {
      // Belum selesai: penolakan tadi karena sebab lain.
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

  // ------------------------------------------------------ kumpul dan keluar

  Future<void> konfirmasiKumpulkan() async {
    final belumDijawab = jumlahBelumDijawab;
    final yakin = await showConfirmnDialog(
      title: 'Kumpulkan jawaban?',
      message: belumDijawab == 0
          ? 'Semua soal sudah dijawab.'
          : 'Masih ada $belumDijawab soal yang belum dijawab.',
      confirmText: 'Kumpulkan',
    );
    if (yakin) await kumpulkanJawaban();
  }

  Future<void> konfirmasiKeluar() async {
    final yakin = await showConfirmnDialog(
      title: 'Keluar dari kuis?',
      message:
          'Jawabanmu tersimpan, tetapi waktu tetap berjalan. '
          'Kamu bisa melanjutkan dari daftar kuis.',
      confirmText: 'Keluar',
    );
    if (!yakin || sudahSelesai) return;

    // Beri kesempatan singkat agar jawaban terakhir terkirim.
    await _tuntaskanPenyimpanan().timeout(
      const Duration(seconds: 5),
      onTimeout: () {},
    );
    Get.back();
  }

  Future<void> kumpulkanJawaban({bool otomatis = false}) async {
    if (sudahSelesai || sedangMengumpulkan.value) return;
    sedangMengumpulkan.value = true;

    try {
      await _tuntaskanPenyimpanan();

      // Kirim pelanggaran dulu; setelah dikumpulkan server menolaknya.
      await Get.find<PelaporPelanggaran>()
          .kirimAntrean()
          .timeout(const Duration(seconds: 5), onTimeout: () {});

      if (_antreanJawaban.isNotEmpty && !otomatis) {
        CLoaders.erorrSnackBar(
          title: 'Jawaban belum terkirim',
          message: 'Periksa koneksimu, lalu coba kumpulkan lagi.',
        );
        return;
      }

      _keHalamanHasil(await _repository.kumpulkanJawaban(percobaanId));
    } on ApiException catch (e) {
      if (e.statusCode == 423) {
        await AlertService.instance.bunyiTerkunci();
      }
      CLoaders.erorrSnackBar(
        title: e.statusCode == 423 ? 'Akun terkunci' : 'Gagal mengumpulkan',
        message: _pesanGalat(e),
      );
    } catch (e) {
      CLoaders.erorrSnackBar(
        title: 'Gagal mengumpulkan',
        message: _pesanGalat(e),
      );
    } finally {
      sedangMengumpulkan.value = false;
    }
  }

  Future<void> _laporPelanggaran(String jenis, String keterangan) async {
    if (sudahSelesai || sedangMemuat.value || _sedangLaporPelanggaran) return;
    if (DateTime.now().isBefore(_laporPelanggaranSetelah)) return;

    _sedangLaporPelanggaran = true;
    _laporPelanggaranSetelah = DateTime.now().add(const Duration(seconds: 3));
    try {
      final hasil = await _repository.laporPelanggaran(
        percobaanId,
        jenis: jenis,
        keterangan: keterangan,
      );
      if (hasil.terkunci) {
        await AlertService.instance.bunyiTerkunci();
        CLoaders.erorrSnackBar(title: 'Akun terkunci', message: hasil.pesan);
      } else {
        await AlertService.instance.bunyiPeringatan();
        CLoaders.warningSnackbar(
          title: 'Pelanggaran tercatat',
          message: hasil.pesan.isNotEmpty
              ? hasil.pesan
              : 'Tetap di aplikasi kuis sampai selesai.',
        );
      }
    } on ApiException catch (e) {
      if (e.statusCode == 423) {
        await AlertService.instance.bunyiTerkunci();
        CLoaders.erorrSnackBar(title: 'Akun terkunci', message: e.displayMessage);
      }
      // error lain: diamkan, jangan ganggu pengerjaan
    } catch (_) {
      // offline / timeout: diamkan
    } finally {
      _sedangLaporPelanggaran = false;
    }
  }

  void _keHalamanHasil(HasilKuis hasil) {
    if (sudahSelesai) return;
    sudahSelesai = true;
    _pewaktu?.cancel();
    _cekPin?.cancel();
    unawaited(KeamananLayar.lepasPin());
    _hentikanPeringatan();

    // Tutup "Semua Soal" dan dialog yang masih terbuka, lalu ganti halaman kuis dengan hasil.
    Get.until((route) => route.settings.name == Routes.quiz);
    Get.offNamed(Routes.result, arguments: hasil);
  }

  String _pesanGalat(Object galat) {
    if (galat is ApiException) return galat.displayMessage;
    if (galat is TimeoutException) {
      return 'Server terlalu lama merespons. Coba lagi.';
    }
    if (galat is SocketException) {
      return 'Tidak ada koneksi ke server. Periksa jaringanmu.';
    }
    return 'Terjadi kesalahan. Coba lagi.';
  }

  @override
  void onClose() {
    _pewaktu?.cancel();
    _cekPin?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    pengguliranNomor.dispose();
    _deteksi.berhenti();
    _pantauStatus?.dispose();
    _timerMengerti?.cancel();
    unawaited(_sirene.buang());
    unawaited(KeamananLayar.akhiriSesi());
    super.onClose();
  }
}
