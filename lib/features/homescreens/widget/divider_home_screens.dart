
import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class DividerHomeScreens extends StatelessWidget {
  const DividerHomeScreens({
    super.key, required this.title, required this.subTitle,
  });

  final String title,subTitle;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: dark ? Ccolors.white : Ccolors.dark,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          subTitle,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Ccolors.info,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
