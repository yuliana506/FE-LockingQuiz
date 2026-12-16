import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

/// Gambar dari server. Kalau [url] kosong atau gagal dimuat, tampil latar polos.
class GambarJaringan extends StatelessWidget {
  const GambarJaringan({
    super.key,
    required this.url,
    this.opacity = 1,
    this.fit = BoxFit.cover,
  });

  final String? url;
  final double opacity;
  final BoxFit fit;

  Widget get _pengganti => const ColoredBox(
    color: Ccolors.darkprimary,
    child: Center(
      child: Icon(Icons.menu_book_rounded, color: Colors.white54, size: 36),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final alamat = url;
    if (alamat == null) return _pengganti;

    return Opacity(
      opacity: opacity,
      child: CachedNetworkImage(
        imageUrl: alamat,
        fit: fit,
        width: double.infinity,
        height: double.infinity,
        placeholder: (_, __) => _pengganti,
        errorWidget: (_, __, ___) => _pengganti,
      ),
    );
  }
}