/// Model untuk alur biodata (onboarding).
/// Bentuknya mengikuti response BiodataController di Laravel.

int? _toInt(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  return int.tryParse(v.toString());
}

/// Data siswa dari endpoint /biodata/{id}
/// Response Laravel: {"message": "...", "data": {...}}
class BiodataModel {
  final int id;
  final String? namaLengkap;
  final String? nis;
  final PilihanModel? jurusan;
  final PilihanModel? tingkat;
  final PilihanModel? kelas;
  final int langkah; // 0 - 5
  final int progresPersen; // 0 - 100
  final bool biodataLengkap;
  final String? selesaiAt;

  const BiodataModel({
    required this.id,
    this.namaLengkap,
    this.nis,
    this.jurusan,
    this.tingkat,
    this.kelas,
    required this.langkah,
    required this.progresPersen,
    required this.biodataLengkap,
    this.selesaiAt,
  });

  /// Terima isi "data" dari response.
  factory BiodataModel.fromJson(Map<String, dynamic> json) {
    return BiodataModel(
      id: _toInt(json['id']) ?? 0,
      namaLengkap: json['nama_lengkap'] as String?,
      nis: json['nis']?.toString(),
      jurusan: json['jurusan'] == null
          ? null
          : PilihanModel.fromJson(json['jurusan'] as Map<String, dynamic>),
      tingkat: json['tingkat'] == null
          ? null
          : PilihanModel.fromJson(json['tingkat'] as Map<String, dynamic>),
      kelas: json['kelas'] == null
          ? null
          : PilihanModel.fromJson(json['kelas'] as Map<String, dynamic>),
      langkah: _toInt(json['langkah']) ?? 0,
      progresPersen: _toInt(json['progres_persen']) ?? 0,
      biodataLengkap: json['biodata_lengkap'] == true ||
          json['biodata_lengkap'] == 1,
      selesaiAt: json['selesai_at'] as String?,
    );
  }
}

/// Pilihan ringkas di dalam biodata:
/// jurusan {id, nama}, tingkat {id, romawi}, kelas {id, nama}
class PilihanModel {
  final int id;
  final String label;

  const PilihanModel({required this.id, required this.label});

  factory PilihanModel.fromJson(Map<String, dynamic> json) {
    return PilihanModel(
      id: _toInt(json['id']) ?? 0,
      // jurusan & kelas memakai "nama", tingkat memakai "romawi"
      label: (json['nama'] ?? json['romawi'] ?? '').toString(),
    );
  }
}

/// Satu item jurusan dari GET /jurusan
class JurusanModel {
  final int id;
  final String kode;
  final String nama;
  final String? ikonUrl;

  const JurusanModel({
    required this.id,
    required this.kode,
    required this.nama,
    this.ikonUrl,
  });

  factory JurusanModel.fromJson(Map<String, dynamic> json) {
    return JurusanModel(
      id: _toInt(json['id']) ?? 0,
      kode: (json['kode'] ?? '').toString(),
      nama: (json['nama'] ?? '').toString(),
      ikonUrl: json['ikon_url'] as String?,
    );
  }
}

/// Satu item tingkat kelas dari GET /tingkat-kelas
class TingkatModel {
  final int id;
  final int angka;
  final String romawi;
  final String? ikonUrl;

  const TingkatModel({
    required this.id,
    required this.angka,
    required this.romawi,
    this.ikonUrl,
  });

  factory TingkatModel.fromJson(Map<String, dynamic> json) {
    return TingkatModel(
      id: _toInt(json['id']) ?? 0,
      angka: _toInt(json['angka']) ?? 0,
      romawi: (json['romawi'] ?? '').toString(),
      ikonUrl: json['ikon_url'] as String?,
    );
  }
}

/// Satu item rombel dari GET /biodata/{id}/kelas
class KelasModel {
  final int id;
  final int nomor;
  final String nama;
  final int jurusanId;
  final int tingkatId;

  const KelasModel({
    required this.id,
    required this.nomor,
    required this.nama,
    required this.jurusanId,
    required this.tingkatId,
  });

  factory KelasModel.fromJson(Map<String, dynamic> json) {
    return KelasModel(
      id: _toInt(json['id']) ?? 0,
      nomor: _toInt(json['nomor']) ?? 0,
      nama: (json['nama'] ?? '').toString(),
      jurusanId: _toInt(json['jurusan_id']) ?? 0,
      tingkatId: _toInt(json['tingkat_id']) ?? 0,
    );
  }
}