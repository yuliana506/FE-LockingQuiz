import 'package:flutter/material.dart';
import 'package:quizz_app/features/aboutquizz/screens/widgets/category_about.dart';
import 'package:quizz_app/features/remainquizz/domain/entities/kuis.dart';
import 'package:quizz_app/util/constans/colors.dart';

class ListCategoryAbout extends StatelessWidget {
  const ListCategoryAbout({super.key, required this.kuis});

  final Kuis kuis;

  String _formatWaktu(DateTime waktu) {
    String dua(int n) => n.toString().padLeft(2, '0');
    return '${dua(waktu.day)}/${dua(waktu.month)}/${waktu.year}, '
        '${dua(waktu.hour)}:${dua(waktu.minute)}';
  }

  Widget _pemisah() => Container(
    width: 1,
    height: 48,
    color: Ccolors.grey.withOpacity(0.4),
  );

  @override
  Widget build(BuildContext context) {
    final durasi = kuis.durasi;
    final berakhir = kuis.berakhirPada;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Ccolors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: CategoryAbout(
                  icon: Icons.quiz_outlined,
                  title: '${kuis.jumlahSoal}',
                  subtitle: 'Soal',
                ),
              ),
              _pemisah(),
              Expanded(
                child: CategoryAbout(
                  icon: Icons.timer_outlined,
                  title: durasi == null ? '∞' : '${durasi.inMinutes}',
                  subtitle: durasi == null ? 'Tanpa batas' : 'Menit',
                ),
              ),
              _pemisah(),
              Expanded(
                child: CategoryAbout(
                  icon: Icons.verified_outlined,
                  title: '${kuis.nilaiKelulusan}',
                  subtitle: 'Nilai minimal',
                ),
              ),
            ],
          ),
          if (berakhir != null) ...[
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.event_outlined,
                  size: 16,
                  color: Ccolors.darkGrey,
                ),
                const SizedBox(width: 6),
                Text(
                  'Ditutup ${_formatWaktu(berakhir)}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Ccolors.darkGrey),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}