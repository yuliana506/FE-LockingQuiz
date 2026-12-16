
import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';

class CfromHeader extends StatelessWidget {
  const CfromHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: Theme.of(
        context,
      ).textTheme.bodySmall?.copyWith(color: Ccolors.primary),
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.search),
        prefixIconColor: Ccolors.primary,
        suffixIcon: const Icon(Icons.tune),
        suffixIconColor: Ccolors.primary,
        labelText: 'ketikkan kuis...',
        labelStyle: TextStyle(color: Ccolors.primary),
        floatingLabelStyle: TextStyle(color: Ccolors.primary),
        filled: true,
        fillColor: Ccolors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Ccolors.primary,
            width: 2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Ccolors.primary,
            width: 2.0,
          ),
        ),
    
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Ccolors.primary,
            width: 2.0,
          ),
        ),
      ),
    );
  }
}
