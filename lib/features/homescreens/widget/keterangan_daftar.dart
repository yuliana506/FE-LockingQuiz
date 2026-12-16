import 'package:flutter/material.dart';

/// Pengganti daftar saat data kosong atau gagal dimuat.
class KeteranganDaftar extends StatelessWidget {
  const KeteranganDaftar({
    super.key,
    required this.tinggi,
    required this.pesan,
    this.onCobaLagi,
  });

  final double tinggi;
  final String pesan;
  final VoidCallback? onCobaLagi;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: tinggi,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(pesan, textAlign: TextAlign.center),
            if (onCobaLagi != null)
              TextButton(onPressed: onCobaLagi, child: const Text('Coba lagi')),
          ],
        ),
      ),
    );
  }
}