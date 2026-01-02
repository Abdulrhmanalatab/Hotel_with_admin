import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/controllers/theme_controller.dart';
import '../../../../core/controllers/language_controller.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/settings_controller.dart';

class AdminSettingsScreen extends GetView<AdminSettingsController> {
  const AdminSettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final languageController = Get.find<LanguageController>();

    return PersistentDrawer(
      userRole: 'admin',
      currentRoute: Get.currentRoute,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'advancedSystemSettings'.tr,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(height: 20),
            _buildSettingsList(themeController, languageController),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsList(
      ThemeController themeController, LanguageController languageController) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          // Dark Mode Toggle
          _buildSettingItem(
            icon: Icons.nightlight_round,
            title: 'darkMode'.tr,
            subtitle: 'darkModeDesc'.tr,
            trailing: Obx(() {
              return Switch(
                value: themeController.isDarkMode,
                onChanged: (value) => themeController.toggleTheme(),
                activeColor: AppColors.primaryColor,
              );
            }),
          ),
          const Divider(),
          
          // Notifications Toggle
          _buildSettingItem(
            icon: Icons.notifications,
            title: 'notifications'.tr,
            subtitle: 'notificationsDesc'.tr,
            trailing: Obx(() {
              return Switch(
                value: controller.notificationsEnabled.value,
                onChanged: (value) => controller.toggleNotifications(value),
                activeColor: AppColors.primaryColor,
              );
            }),
          ),
          const Divider(),
          
          // Language Selection
          _buildSettingItem(
            icon: Icons.language,
            title: 'language'.tr,
            subtitle: 'languageDesc'.tr,
            trailing: Obx(() {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  languageController.currentLanguage == 'ar' ? 'العربية' : 'English',
                  style: const TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildLanguageOption(
                  language: 'ar',
                  label: 'العربية',
                  isActive: languageController.currentLanguage == 'ar',
                  onTap: () => languageController.setLanguage('ar'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildLanguageOption(
                  language: 'en',
                  label: 'English',
                  isActive: languageController.currentLanguage == 'en',
                  onTap: () => languageController.setLanguage('en'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          // Currency Setting
          _buildSettingItem(
            icon: Icons.currency_exchange,
            title: 'currency'.tr,
            subtitle: 'currencyDesc'.tr,
            trailing: Text(
              'USD',
              style: const TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Divider(),
          
          // Appearance Section
          _buildSettingItem(
            icon: Icons.palette,
            title: 'appearance'.tr,
            subtitle: 'appearanceDesc'.tr,
            trailing: null,
          ),
          const SizedBox(height: 10),
          _buildThemeOptions(themeController),
          const SizedBox(height: 20),
          
          // Advanced Settings
          _buildMenuSettingItem(
            icon: Icons.backup,
            title: 'dataBackup'.tr,
            subtitle: 'dataBackupDesc'.tr,
            onTap: () => controller.createBackup(),
          ),
          const Divider(),
          _buildMenuSettingItem(
            icon: Icons.list_alt,
            title: 'systemLogs'.tr,
            subtitle: 'systemLogsDesc'.tr,
            onTap: () => controller.viewSystemLogs(),
          ),
          const Divider(),
          _buildMenuSettingItem(
            icon: Icons.privacy_tip,
            title: 'privacyPolicy'.tr,
            subtitle: 'privacyPolicyDesc'.tr,
            onTap: () => controller.viewPrivacyPolicy(),
          ),
          const Divider(),
          _buildMenuSettingItem(
            icon: Icons.description,
            title: 'termsOfService'.tr,
            subtitle: 'termsOfServiceDesc'.tr,
            onTap: () => controller.viewTermsOfService(),
          ),
          const Divider(),
          _buildMenuSettingItem(
            icon: Icons.info,
            title: 'aboutApp'.tr,
            subtitle: 'version 2.1.0 - BookEase',
            onTap: () => controller.viewAboutApp(),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget? trailing,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryColor),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: AppColors.darkGray),
      ),
      trailing: trailing,
    );
  }

  Widget _buildMenuSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryColor),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: AppColors.darkGray),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.primaryColor),
      onTap: onTap,
    );
  }

  Widget _buildLanguageOption({
    required String language,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primaryColor
              : AppColors.grayLight.withOpacity(0.3),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isActive ? AppColors.primaryColor : AppColors.grayLight,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : AppColors.secondaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildThemeOptions(ThemeController themeController) {
    return Row(
      children: [
        Expanded(
          child: _buildThemeOption(
            theme: 'light',
            icon: Icons.light_mode,
            label: 'light'.tr,
            isActive: !themeController.isDarkMode,
            onTap: () => themeController.toggleTheme(),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildThemeOption(
            theme: 'dark',
            icon: Icons.dark_mode,
            label: 'dark'.tr,
            isActive: themeController.isDarkMode,
            onTap: () => themeController.toggleTheme(),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildThemeOption(
            theme: 'auto',
            icon: Icons.brightness_auto,
            label: 'auto'.tr,
            isActive: false,
            onTap: () => controller.setAutoTheme(),
          ),
        ),
      ],
    );
  }

  Widget _buildThemeOption({
    required String theme,
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primaryColor.withOpacity(0.1)
              : Get.theme.cardColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isActive ? AppColors.primaryColor : AppColors.grayLight,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isActive ? AppColors.primaryColor : AppColors.darkGray,
              size: 24,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppColors.primaryColor : AppColors.secondaryColor,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}