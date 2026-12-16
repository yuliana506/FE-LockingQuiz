import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

class CategoryContainer extends StatelessWidget {
  const CategoryContainer({
    super.key,
    required this.data,
    required this.onTap,
    required this.isSelected,
  });

  final String data;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),

        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Ccolors.darkprimary,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? Ccolors.secondary : Colors.transparent,
            width: 4,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            data,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Ccolors.white,
              overflow: TextOverflow.ellipsis,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
