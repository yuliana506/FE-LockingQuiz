import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quizz_app/util/constans/colors.dart';
import 'package:quizz_app/util/helpers/helper.dart';

class CtextEditForm extends StatelessWidget {
  const CtextEditForm({
    super.key,
    required this.labelText,
    required this.controller,
    required this.isEmptyObs,
    required this.onClearPressed,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  final String labelText;
  final TextEditingController controller;
  final RxBool isEmptyObs;
  final VoidCallback onClearPressed;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    final dark = ChelperDictionary.isDarkMode(context);

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: labelText,

        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),

        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Ccolors.secondary, width: 2.0),
        ),
        border: const UnderlineInputBorder(),
        suffixIcon: Obx(
          () => !isEmptyObs.value
              ? IconButton(
                  onPressed: onClearPressed,
                  icon: Icon(Icons.clear, size: 20),
                )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}