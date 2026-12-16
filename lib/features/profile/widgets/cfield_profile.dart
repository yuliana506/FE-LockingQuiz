import 'package:flutter/material.dart';
import 'package:quizz_app/util/constans/colors.dart';


class CfieldProfil extends StatelessWidget {
  const CfieldProfil({
    super.key,
    required this.label,
    this.controller,
    this.initialValue,
    this.readOnly = false,
    this.obscureText = false,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.keyboardType,
    this.textInputAction,
  });

  final String label;
  final TextEditingController? controller;
  final String? initialValue;
  final bool readOnly;
  final bool obscureText;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: teks.titleMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextFormField(
            controller: controller,
            initialValue: controller == null ? initialValue : null,
            readOnly: readOnly,
            obscureText: obscureText,
            enableInteractiveSelection: !readOnly,
            validator: validator,
            onChanged: onChanged,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            style: teks.bodyLarge?.copyWith(
              color: readOnly ? Colors.white70 : Colors.white,
            ),
            cursorColor: Colors.white,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              suffixIcon: suffixIcon ??
                  (readOnly
                      ? const Icon(Icons.lock_outline,
                          color: Colors.white54, size: 18)
                      : null),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Ccolors.secondary, width: 2),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 2),
              ),
              errorBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 2),
              ),
              focusedErrorBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 2),
              ),
              errorStyle: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}