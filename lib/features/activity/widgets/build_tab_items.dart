import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

class BuildTabItems extends StatelessWidget {
  const BuildTabItems({
    super.key,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    required this.context,
  });
  final BuildContext context;
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child:  Column(
          mainAxisSize:  MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style:  Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w400
                  ),
                ),
                const SizedBox(width: 6,),
                Icon(icon, size:  16,
                )
              ],
            ),
            const SizedBox(height: 8,),
            Container(
              height: 3,
              width: double.infinity,
              decoration: BoxDecoration(
                color: isSelected ? Ccolors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(10)
              ),
            )
          ],
        ),
      ),
    );
  }
}
