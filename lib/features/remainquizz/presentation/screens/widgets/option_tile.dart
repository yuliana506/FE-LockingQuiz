import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.index,
    this.text,
    this.imageUrl,
    this.color,
    this.onTap,
  });

  final int index;

  /// Boleh kosong: pilihan bisa berupa gambar saja.
  final String? text;
  final String? imageUrl;

  /// Warna isi lingkaran. Null berarti tidak dipilih.
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final adaTeks = text != null && text!.isNotEmpty;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color ?? Colors.white,
                border: Border.all(color: color ?? Ccolors.grey),
              ),
              child: Text(
                String.fromCharCode(65 + index), // A, B, C, D, E
                style: TextStyle(
                  color: color == null ? Ccolors.grey : Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (imageUrl != null)
                    CachedNetworkImage(
                      imageUrl: imageUrl!,
                      height: 110,
                      fit: BoxFit.contain,
                      errorWidget: (_, __, ___) => const Icon(Icons.broken_image),
                    ),
                  if (imageUrl != null && adaTeks) const SizedBox(height: 6),
                  if (adaTeks)
                    Text(
                      text!,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Ccolors.dark,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}