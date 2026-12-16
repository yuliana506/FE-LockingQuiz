import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

class CprofileHomeScreen extends StatelessWidget {
  const CprofileHomeScreen({
    super.key,
    this.onTap,
    this.fotoUrl,
    required this.isLoading,
  });

  final VoidCallback? onTap;
  final String? fotoUrl;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final ImageProvider gambar = fotoUrl != null
        ? CachedNetworkImageProvider(fotoUrl!)
        : const AssetImage('assets/img/image_appBar.png');

    return GestureDetector(
      onDoubleTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Ccolors.primary,
        ),
        child: CircleAvatar(
          radius: 10,
          backgroundImage: gambar,
          onBackgroundImageError: (_, _) {},
          backgroundColor: Ccolors.primary,
          child: isLoading
              ? const CircularProgressIndicator(color: Ccolors.white)
              : null,
        ),
      ),
    );
  }
}
