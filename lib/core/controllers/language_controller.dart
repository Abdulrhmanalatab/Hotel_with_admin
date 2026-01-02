import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageController extends GetxController {
  static LanguageController get to => Get.find();
  
  final RxString _currentLanguage = 'ar'.obs;
  String get currentLanguage => _currentLanguage.value;
  
  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguage();
  }
  
  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLang = prefs.getString('language') ?? 'ar';
    _currentLanguage.value = savedLang;
    await setLanguage(savedLang);
  }
  
  Future<void> setLanguage(String langCode) async {
    if (langCode == 'ar') {
      Get.updateLocale(const Locale('ar'));
    } else {
      Get.updateLocale(const Locale('en'));
    }
    
    _currentLanguage.value = langCode;
    
    // Save preference
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', langCode);
  }
  
  void toggleLanguage() {
    final newLang = currentLanguage == 'ar' ? 'en' : 'ar';
    setLanguage(newLang);
  }
  
  bool get isRTL => currentLanguage == 'ar';
}