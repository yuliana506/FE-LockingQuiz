import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class HeaderAbout extends StatelessWidget {
  const HeaderAbout({
    super.key, required this.titleAbout, required this.author,
  });

  final String titleAbout, author;
  

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titleAbout,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: dark ? Ccolors.white : Ccolors.darkerGrey,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.start,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.co_present_outlined,
                color: dark ? Ccolors.buttonDisabled : Ccolors.darkGrey,
                size: 21,
              ),
              const SizedBox(width: 8),
              Text(
                author,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: dark
                      ? Ccolors.buttonDisabled
                      : Ccolors.darkGrey,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
