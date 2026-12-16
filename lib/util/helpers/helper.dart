import 'package:flutter/material.dart';

class ChelperDictionary {
  static bool isDarkMode(BuildContext context){
    return Theme.of(context).brightness == Brightness.dark;
  } 
}