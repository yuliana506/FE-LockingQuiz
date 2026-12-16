import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class GradientBackground extends StatelessWidget {
  const GradientBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            dark ? Ccolors.primary : Ccolors.secondary,
            dark ? Ccolors.black : Ccolors.white,
            dark ? Ccolors.black : Ccolors.white,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.0, 0.55, 1.0],
        ),
      ),
      child: child,
    );
  }
}