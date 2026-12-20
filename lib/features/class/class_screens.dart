import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/class/controller/kelas_controller.dart';
import 'package:quizz_app/features/class/widgets/filter_mapel_sheet.dart';
import 'package:quizz_app/features/class/widgets/header_mapel.dart';
import 'package:quizz_app/features/class/widgets/kartu_mapel.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/daftar_kuis_page.dart';
import 'package:quizz_app/util/constans/colors.dart';

class ClassScreens extends StatelessWidget {
  const ClassScreens({super.key});

  Future<void> _buka(KelasController c, String nama) async {
    await Get.to(() => DaftarKuisPage(mataPelajaran: nama));
    await c.beranda.muat();
  }

  @override
  Widget build(BuildContext context) {
    // GetBuilder membuat controller saat layar muncul dan menghapusnya saat
    // layar ditutup (autoRemove), jadi tidak perlu State.dispose().
    return GetBuilder<KelasController>(
      init: KelasController(),
      builder: (c) => Scaffold(
        body: RefreshIndicator(
          onRefresh: c.beranda.muat,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverSafeArea(
                bottom: false,
                sliver: SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  sliver: SliverList.list(
                    children: [
                      const HeaderMapel(),
                      const SizedBox(height: 16),
                      _KolomCari(c: c),
                      const SizedBox(height: 20),
                      _JudulDaftar(c: c),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
              Obx(() => _isi(c)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _isi(KelasController c) {
    final memuat = c.beranda.sedangMemuat.value;
    final galat = c.beranda.pesanGalat.value;
    final daftar = c.tampil;
    final semuaKosong = c.beranda.daftarMapel.isEmpty;

    if (memuat && semuaKosong) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (daftar.isEmpty) {
      final pesan = galat != null && semuaKosong
          ? galat
          : semuaKosong
          ? 'Belum ada mata pelajaran'
          : 'Tidak ada mata pelajaran yang cocok';
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(pesan, textAlign: TextAlign.center),
              if (!semuaKosong && c.filterAktif)
                TextButton(
                  onPressed: c.reset,
                  child: const Text('Reset filter'),
                ),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      sliver: SliverList.separated(
        itemCount: daftar.length,
        separatorBuilder: (_, _) => const SizedBox(height: 14),
        itemBuilder: (_, i) => KartuMapel(
          mapel: daftar[i],
          onTap: () => _buka(c, daftar[i].nama),
        ),
      ),
    );
  }
}

/// Kolom pencarian dengan isi lavender dan garis biru.
class _KolomCari extends StatelessWidget {
  const _KolomCari({required this.c});

  final KelasController c;

  OutlineInputBorder get _garis => OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: const BorderSide(color: Ccolors.primary, width: 2),
  );

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: c.pencarian,
      textInputAction: TextInputAction.search,
      onChanged: c.cari,
      style: Theme.of(
        context,
      ).textTheme.bodyMedium?.copyWith(color: Ccolors.primary),
      decoration: InputDecoration(
        hintText: 'Ketikkan mata pelajaran...',
        hintStyle: TextStyle(color: Ccolors.primary.withValues(alpha: 0.8)),
        suffixIcon: const Icon(Icons.search_rounded, color: Ccolors.primary),
        filled: true,
        fillColor: Ccolors.primary.withValues(alpha: 0.2),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        border: _garis,
        focusedBorder: _garis,
        enabledBorder: _garis,
      ),
    );
  }
}

/// Baris "Daftar Pelajaran", tombol filter, dan jumlah mapel yang tampil.
class _JudulDaftar extends StatelessWidget {
  const _JudulDaftar({required this.c});

  final KelasController c;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            'Daftar Pelajaran',
            style: teks.titleLarge?.copyWith(color: Ccolors.darkprimary),
          ),
        ),
        Obx(
          () => IconButton(
            tooltip: 'Filter',
            visualDensity: VisualDensity.compact,
            onPressed: () => tampilkanFilterMapel(c),
            icon: Badge(
              isLabelVisible: c.filterAktif,
              smallSize: 8,
              child: const Icon(Icons.tune_rounded, color: Ccolors.primary),
            ),
          ),
        ),
        const SizedBox(width: 4),
        Obx(
          () => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: Ccolors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${c.tampil.length} tersedia',
              style: teks.labelMedium?.copyWith(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
