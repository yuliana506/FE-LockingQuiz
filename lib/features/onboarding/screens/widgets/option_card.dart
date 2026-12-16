import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

/// Kartu pilihan onboarding (jurusan, tingkat kelas, dll).
///
/// Gambar bisa dari server ([imageUrl]) atau dari assets ([imagePath]).
/// Kalau [imageUrl] diisi, itu yang dipakai. Kalau keduanya kosong atau
/// gambar gagal dimuat, ditampilkan ikon pengganti.
class OptionCard extends StatelessWidget {
  const OptionCard({
    super.key,
    required this.label,
    this.imagePath,
    this.imageUrl,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final String? imagePath;
  final String? imageUrl;
  final bool isSelected;
  final VoidCallback onTap;

  Widget _placeholder() => const Center(
        child: Icon(
          Icons.school_outlined,
          size: 48,
          color: Colors.black38,
        ),
      );

  Widget _gambar() {
    final url = imageUrl;
    if (url != null && url.isNotEmpty) {
      return Image.network(
        url,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    }

    final path = imagePath;
    if (path != null && path.isNotEmpty) {
      return Image.asset(
        path,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    }

    return _placeholder();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? Ccolors.secondary : Colors.transparent,
                width: 4,
              ),
            ),
            child: AspectRatio(
              aspectRatio: 1,
              child: _gambar(),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Ccolors.white,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}