
import 'package:flutter/material.dart';
import 'package:quizz_app/util/theme/custom_theme.dart/appbar_theme.dart';
import 'package:quizz_app/util/theme/custom_theme.dart/bottom_sheet_theme.dart';
import 'package:quizz_app/util/theme/custom_theme.dart/checkbox_theme.dart';
import 'package:quizz_app/util/theme/custom_theme.dart/chip_theme.dart';
import 'package:quizz_app/util/theme/custom_theme.dart/elevated_button_theme.dart';
import 'package:quizz_app/util/theme/custom_theme.dart/outline_button_theme.dart';
import 'package:quizz_app/util/theme/custom_theme.dart/text_field_theme.dart';
import 'package:quizz_app/util/theme/custom_theme.dart/text_theme.dart';


class CthemeApp {
  CthemeApp._();
  static ThemeData lightTheme =ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor:Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    textTheme:CtextTheme.lightTextTheme,
    elevatedButtonTheme:CelevatedButtonTheme.ligtElevatedButtonTheme,
    appBarTheme: CappBarTheme.lightAppBarTheme,
    bottomSheetTheme: CbottomSheetTheme.lightBottomSheetTheme,
    outlinedButtonTheme: CoutlineButtonTheme.lightOutlineButtonTheme,
    inputDecorationTheme: CtextFormFieldTheme.lightInputDecorationTheme,
    chipTheme: CchipTheme.lightChipTheme,
    checkboxTheme: CcheckBoxTheme.lightCheckBoxTheme,
    
  );
  static ThemeData darkTheme =ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    primaryColor:Colors.blue,
    scaffoldBackgroundColor: Colors.black,
    textTheme:CtextTheme.darkTextTheme,
    elevatedButtonTheme:CelevatedButtonTheme.darkElevatedButtonTheme,
    appBarTheme: CappBarTheme.darkAppBarTheme,
    bottomSheetTheme: CbottomSheetTheme.darkBottomSheetTheme,
    outlinedButtonTheme: CoutlineButtonTheme.darkOutlineButtonTheme,
    inputDecorationTheme: CtextFormFieldTheme.darkInputDecorationTheme,
    chipTheme: CchipTheme.darkChipTheme,
    checkboxTheme: CcheckBoxTheme.darkCheckBoxTheme,
  );
}