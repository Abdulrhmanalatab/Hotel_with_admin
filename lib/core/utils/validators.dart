import 'package:get/get.dart';

class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'emailRequired'.tr;
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'emailInvalid'.tr;
    }
    return null;
  }
  
  static String? validateRequired(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return fieldName != null 
          ? '${'fieldRequired'.tr} $fieldName'
          : 'fieldRequired'.tr;
    }
    return null;
  }
  
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'passwordRequired'.tr;
    }
    if (value.length < 6) {
      return 'passwordMinLength'.trParams({'n': '6'});
    }
    return null;
  }
  
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'phoneRequired'.tr;
    }
    if (!RegExp(r'^\+?[\d\s\-\(\)]+$').hasMatch(value)) {
      return 'phoneInvalid'.tr;
    }
    return null;
  }
  
  static String? validateConfirmPassword(String? value, String? password) {
    if (value != password) {
      return 'passwordMismatch'.tr;
    }
    return null;
  }
}