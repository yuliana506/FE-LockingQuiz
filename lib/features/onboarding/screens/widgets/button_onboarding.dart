
import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

class ConboardingButton extends StatelessWidget {
  const ConboardingButton({
    super.key, required this.color, required this.text, required this.icon, required this.onTap,
  });

  final Color color;
  final String text;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 20,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        minimumSize: const Size(double.infinity, 62),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(color: Ccolors.white),
          ),
          const SizedBox(width: 8),
           Icon(
            icon,
            size: 20,
            color: Ccolors.white,
          ),
        ],
      ),
    );
  }
}
