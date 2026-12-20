import 'package:quizz_app/features/remainquizz/data/datasources/kuis_data_source.dart';
import 'package:quizz_app/features/remainquizz/data/models/hasil_kuis_model.dart';
import 'package:quizz_app/features/remainquizz/data/models/kuis_model.dart';
import 'package:quizz_app/features/remainquizz/data/models/parser_json.dart';
import 'package:quizz_app/features/remainquizz/data/models/pengerjaan_model.dart';
import 'package:quizz_app/features/remainquizz/data/models/riwayat_kuis_model.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/hasi_kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/pelanggaran.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/pengerjaan.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/riwayat_kuis.dart';
import 'package:quizz_app/features/remainquizz/domain/exceptions/kuis_exception.dart';
import 'package:quizz_app/features/remainquizz/domain/repositories/kuis_repository.dart';

class KuisRepositoryImpl implements KuisRepository {
  const KuisRepositoryImpl(this._sumberData);

  final KuisDataSource _sumberData;

  @override
  Future<List<MataPelajaran>> ambilDaftarMapel() async {
    final daftar = await _sumberData.ambilDaftarMapel();
    return daftar.map(MataPelajaranModel.fromJson).toList();
  }

  @override
  Future<List<Kuis>> ambilDaftarKuis({String? mataPelajaran}) async {
    final daftar = await _sumberData.ambilDaftarKuis(
      mataPelajaran: mataPelajaran,
    );
    // return daftar.map(KuisModel.fromJson).toList();
    return daftar.map<Kuis>(KuisModel.fromJson).toList();
  }

  @override
  Future<Kuis> ambilDetailKuis(int kuisId) async =>
      KuisModel.fromJson(await _sumberData.ambilDetailKuis(kuisId));

  @override
  Future<int> mulaiPercobaan(int kuisId, {String? kodeAkses}) async {
    final percobaan = await _sumberData.mulaiPercobaan(
      kuisId,
      kodeAkses: kodeAkses,
    );
    return percobaan['id'] as int;
  }

  @override
  Future<SesiPengerjaan> ambilSesiPengerjaan(int percobaanId) async {
    try {
      return SesiPengerjaanModel.fromJson(
        await _sumberData.ambilSesiPengerjaan(percobaanId),
      );
    } on ApiExceptionDenganIsi catch (galat) {
      final hasil = galat.isi['result'];
      if (galat.statusCode == 422 && hasil is Map<String, dynamic>) {
        throw PercobaanSudahSelesaiException(HasilKuisModel.fromJson(hasil));
      }
      rethrow;
    }
  }

  @override
  Future<void> simpanJawaban(
    int percobaanId, {
    required int soalId,
    int? pilihanId,
  }) => _sumberData.simpanJawaban(
    percobaanId,
    soalId: soalId,
    pilihanId: pilihanId,
  );

  @override
  Future<HasilKuis> kumpulkanJawaban(int percobaanId) async =>
      HasilKuisModel.fromJson(await _sumberData.kumpulkanJawaban(percobaanId));

  @override
  Future<HasilKuis> ambilHasil(int percobaanId) async =>
      HasilKuisModel.fromJson(await _sumberData.ambilHasil(percobaanId));

  @override
  Future<Pembahasan> ambilPembahasan(int percobaanId) async {
    try {
      return PembahasanModel.fromJson(
        await _sumberData.ambilPembahasan(percobaanId),
      );
    } on ApiExceptionDenganIsi catch (galat) {
      if (galat.statusCode == 403 && galat.isi.containsKey('dibuka_pada')) {
        throw PembahasanBelumTerbukaException(
          galat.message,
          bacaWaktu(galat.isi['dibuka_pada']),
        );
      }
      rethrow;
    }
  }

  @override
  Future<List<RiwayatKuis>> ambilRiwayat() async {
    final daftar = await _sumberData.ambilRiwayat();
    return daftar.map(RiwayatKuisModel.fromJson).toList();
  }

  @override
Future<StatusPelanggaran> laporPelanggaran(
  int percobaanId, {
  required String jenis,
  String? keterangan,
}) async {
  Map<String, dynamic> isi;
  try {
    isi = await _sumberData.laporPelanggaran(
      percobaanId,
      jenis: jenis,
      keterangan: keterangan,
    );
  } on ApiExceptionDenganIsi catch (galat) {
    if (galat.statusCode != 423) rethrow;
    isi = galat.isi;
  }

  return StatusPelanggaran(
    terkunci: isi['terkunci'] == true,
    jumlah: isi['jumlah_pelanggaran'] as int? ?? 0,
    maksimal: isi['maks_pelanggaran'] as int? ?? 0,
  );
}

  @override
Future<void> tebusToken(String token) => _sumberData.tebusToken(token);
}
