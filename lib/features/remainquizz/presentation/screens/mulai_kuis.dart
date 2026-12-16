import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/loading_quizz-page.dart';
import 'package:quizz_app/features/remainquizz/presentation/screens/loading_quizz.dart';

/// Meminta kode akses bila perlu, lalu membuka layar loading yang memulai kuis.
Future<void> mulaiKuis(Kuis kuis) async {
  String? kode;

  // Melanjutkan percobaan yang sedang berjalan tidak meminta kode lagi.
  if (kuis.butuhKodeAkses && !kuis.sedangDikerjakan) {
    kode = await Get.dialog<String>(const _DialogKodeAkses());
    if (kode == null) return;
  }

  Get.to(() => LoadingKuisPage(kuis: kuis, kodeAkses: kode,));
}

class _DialogKodeAkses extends StatefulWidget {
  const _DialogKodeAkses();

  @override
  State<_DialogKodeAkses> createState() => _DialogKodeAksesState();
}

class _DialogKodeAksesState extends State<_DialogKodeAkses> {
  final _pengendali = TextEditingController();

  void _kirim() {
    final kode = _pengendali.text.trim().toUpperCase();
    if (kode.isNotEmpty) Get.back(result: kode);
  }

  @override
  void dispose() {
    _pengendali.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Kode akses'),
      content: TextField(
        controller: _pengendali,
        autofocus: true,
        maxLength: 10,
        textCapitalization: TextCapitalization.characters,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _kirim(),
        decoration: const InputDecoration(
          hintText: 'Masukkan kode dari guru',
        ),
      ),
      actions: [
        TextButton(onPressed: Get.back, child: const Text('Batal')),
        FilledButton(onPressed: _kirim, child: const Text('Mulai')),
      ],
    );
  }
}