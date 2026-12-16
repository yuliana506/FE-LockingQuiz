import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

class Stat extends StatelessWidget {
  const Stat({super.key, required this.icon, required this.label, required this.value});

final IconData icon;
final String label, value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: Ccolors.white,),
          const SizedBox(height: 4,),
          Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Ccolors.white),),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Ccolors.white),
          )
        ],
      ),
    );
  }
}