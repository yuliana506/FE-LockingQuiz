import 'dart:core';

class Cvalidator {
  // Empty Text validation
  static String? validateEmptyText(String? fieldName, String? value){
    if (value == null || value.isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }


  static String? validateEmail(String? value){
    if (value == null || value.isEmpty) {
      return 'email is required';
    }
    // regular expression for email validation
    final emailRegeExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegeExp.hasMatch(value)){
      return ' invalid email address';
    }
    return null;
    
  }

  static String? validatePassword(String? value){
    if (value == null || value.isEmpty) {
      return 'password is required';
    }
    // check for minimum password length
    if (value.length <6) {
      return 'password must be at least 6 characters long';
      
    }

    // check for uppercase letters
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'password must be at least one uppercase letter';
      
    }
    // check for numbers
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'number must be contain at least on number';
      
    }
    // check for special character
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'password must be contain at least on number';
      
    }

    return null;
  }

  static String? validatePhoneNumber(String? value){
    if (value == null || value.isEmpty) {
      return '08 is required';
    }
    // regular epsression for phone number validation 
    final phoneRegExp = RegExp(r'^\d{10}$');

    if (!phoneRegExp.hasMatch(value)){
      return 'invalid phone number format (10 digits required)';
    }

    return null;
  }
}