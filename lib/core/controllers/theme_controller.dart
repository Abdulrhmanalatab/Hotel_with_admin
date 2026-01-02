import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  static ThemeController get to => Get.find();
  
  final RxBool _isDarkMode = false.obs;
  bool get isDarkMode => _isDarkMode.value;
  
  @override
  void onInit() {
    super.onInit();
    _loadThemePreference();
  }
  
  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getBool('darkMode') ?? false;
    _isDarkMode.value = savedTheme;
    _updateTheme();
  }
  
  void toggleTheme() {
    _isDarkMode.value = !_isDarkMode.value;
    _updateTheme();
    _saveThemePreference();
  }
  
  void _updateTheme() {
    Get.changeThemeMode(
      isDarkMode ? ThemeMode.dark : ThemeMode.light,
    );
  }
  
  Future<void> _saveThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', isDarkMode);
  }
}