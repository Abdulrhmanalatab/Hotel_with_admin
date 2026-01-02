import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/controllers/theme_controller.dart';
import '../../../../core/values/colors.dart';

class AdminSettingsController extends GetxController {
  final RxBool notificationsEnabled = true.obs;
  final RxBool darkModeEnabled = false.obs;
  final RxString selectedLanguage = 'ar'.obs;
  final RxString selectedTheme = 'light'.obs;
  
  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }
  
  void _loadSettings() {
    // Load settings from local storage
    // This is a placeholder - implement with shared_preferences
  }
  
  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
    // Save to local storage
    _saveSettings();
    
    Get.snackbar(
      'success'.tr,
      value ? 'notificationsEnabled'.tr : 'notificationsDisabled'.tr,
      backgroundColor: AppColors.successColor,
      colorText: Colors.white,
    );
  }
  
  void setAutoTheme() {
    final themeController = Get.find<ThemeController>();
    // Check system preference
    final isDarkMode = Get.isDarkMode;
    if (isDarkMode) {
      themeController.toggleTheme();
    }
    
    selectedTheme.value = 'auto';
    Get.snackbar(
      'success'.tr,
      'autoThemeSet'.tr,
      backgroundColor: AppColors.successColor,
      colorText: Colors.white,
    );
  }
  
  void createBackup() {
    Get.toNamed('/admin/settings/backup');
  }
  
  void viewSystemLogs() {
    Get.toNamed('/admin/settings/logs');
  }
  
  void viewPrivacyPolicy() {
    Get.toNamed('/privacy-policy');
  }
  
  void viewTermsOfService() {
    Get.toNamed('/terms-of-service');
  }
  
  void viewAboutApp() {
    Get.toNamed('/about-app');
  }
  
  Future<void> _saveSettings() async {
    // Save settings to local storage
    // This is a placeholder - implement with shared_preferences
  }
}