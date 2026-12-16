import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

Future<bool> showConfirmnDialog ({
  required String title,
  required String message,
  required String confirmText,

}) async {
  final result = await Get.dialog<bool>(
    AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(onPressed: () => Get.back(result: false), 
        child: const Text('Batal')),
        FilledButton(onPressed: () => Get.back(result: true), 
        child: Text(confirmText))
      ],
    )
  );
  return result ?? false;
}