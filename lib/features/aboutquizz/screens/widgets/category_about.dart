import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class CategoryAbout extends StatelessWidget {
  const CategoryAbout({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title, subtitle;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    final tema = Theme.of(context).textTheme;

    return Column(
      children: [
        Icon(icon, size: 22, color: Ccolors.primary),
        const SizedBox(height: 6),
        Text(
          title,
          style: tema.titleLarge?.copyWith(
            color: dark ? Ccolors.white : Ccolors.darkerGrey,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: tema.bodySmall?.copyWith(color: Ccolors.darkGrey),
        ),
      ],
    );
  }
}