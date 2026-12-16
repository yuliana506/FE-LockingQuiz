
import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

class CdividerSignUp extends StatelessWidget {
  const CdividerSignUp({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            thickness: 0.7,
            color: dark ? Ccolors.darkGrey : Ccolors.grey,
            indent: 0,
            endIndent: 5,
          ),
        ),
        Text(
          'Or',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Ccolors.darkGrey,
            fontWeight: FontWeight.w600,
          ),
        ),
        Expanded(
          child: Divider(
            thickness: 0.7,
            color: Ccolors.grey,
            indent: 5,
            endIndent: 0,
          ),
        ),
      ],
    );
  }
}
