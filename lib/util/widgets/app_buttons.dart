import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

class CPrimarybutton extends StatelessWidget {
  const CPrimarybutton({super.key, required this.text, this.onPressed});

  final String text;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: Ccolors.secondary,
        foregroundColor: Ccolors.white,
        minimumSize: const Size.fromHeight(44),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Text(
        text,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: Ccolors.white),
      ),
    );
  }
}
