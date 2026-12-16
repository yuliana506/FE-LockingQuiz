import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

class CsecondaryButton extends StatelessWidget {
  const CsecondaryButton({super.key, required this.text, this.onPressed});

  final String text;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: Ccolors.darkprimary,
        minimumSize: const Size.fromHeight(44),
        side: BorderSide(
          color: onPressed == null ? Ccolors.grey : Ccolors.darkprimary,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: Ccolors.darkprimary),
      ),
    );
  }
}
