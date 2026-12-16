import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

class CbuttonRegister extends StatelessWidget {
  const CbuttonRegister({
    super.key,
    required this.color,
    required this.text,
    required this.icon,
    required this.onTap,
    this.isLoading = false,
  });

  final Color color;
  final String text;
  final IconData icon;
  final VoidCallback onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        disabledBackgroundColor: color.withOpacity(0.6),
        side: BorderSide.none,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        minimumSize: const Size(double.infinity, 62),
      ),
      child: isLoading
          ? const SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                color: Ccolors.white,
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  text,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(color: Ccolors.white),
                ),
                const SizedBox(width: 8),
                Icon(icon, size: 20, color: Ccolors.white),
              ],
            ),
    );
  }
}