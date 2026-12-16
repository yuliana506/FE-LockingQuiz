import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class CcircularIcons extends StatelessWidget {
  const CcircularIcons({
    super.key,
    this.width = 20,
    this.height = 20,
    this.sizes,
    required this.icon,
    this.color,
    this.backgroundColor,
    this.onPressed,
  });

  final double? width, height, sizes;
  final IconData icon;
  final Color? color;
  final Color? backgroundColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor != null
            ? backgroundColor!
            : ChelperDictionary.isDarkMode(context)
            ? Ccolors.black
            : Ccolors.white,
        borderRadius: BorderRadius.circular(100),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        onPressed: onPressed,
        icon: Icon(icon, color: color, size: sizes),
      ),
    );
  }
}