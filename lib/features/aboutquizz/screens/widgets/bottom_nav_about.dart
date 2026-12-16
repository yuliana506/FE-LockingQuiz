import 'package:flutter/material.dart';
import 'package:quizz_app/features/aboutquizz/screens/widgets/button_about.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';
import 'package:quizz_app/util/widgets/secondary_button.dart';

class ButtonAboutBar extends StatelessWidget {
  const ButtonAboutBar({
    super.key,
    required this.teksTombol,
    this.onMulai,
    this.onPembahasan,
  });

  final String teksTombol;

  /// Null berarti siswa sudah lulus.
  final VoidCallback? onMulai;

  /// Null berarti belum ada pembahasan.
  final VoidCallback? onPembahasan;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final mulai = onMulai;

    return Container(
      color: dark ? Colors.black : Colors.white,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (mulai != null)
                CbuttonAbout(
                  color: Ccolors.secondary,
                  text: teksTombol,
                  icon: Icons.quiz,
                  onTap: mulai,
                )
              else
                Text(
                  'Kamu sudah lulus kuis ini.',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(color: Ccolors.succes),
                ),
              if (onPembahasan != null) ...[
                const SizedBox(height: 8),
                CsecondaryButton(
                  text: 'Lihat pembahasan',
                  onPressed: onPembahasan,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}