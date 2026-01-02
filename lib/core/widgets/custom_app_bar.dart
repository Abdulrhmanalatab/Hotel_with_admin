import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/language_controller.dart';
import '../controllers/theme_controller.dart';
import '../values/colors.dart';
import '../values/strings.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final List<Widget>? actions;
  final bool showLanguageToggle;
  final bool showThemeToggle;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.showBackButton = true,
    this.actions,
    this.showLanguageToggle = false,
    this.showThemeToggle = false,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    final languageController = Get.find<LanguageController>();
    final themeController = Get.find<ThemeController>();

    return AppBar(
      backgroundColor: Get.theme.appBarTheme.backgroundColor,
      elevation: 2,
      centerTitle: true,
      title: Text(
        title.tr,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      leading: showBackButton
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Get.back(),
            )
          : null,
      actions: [
        if (showLanguageToggle)
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () => languageController.toggleLanguage(),
            tooltip: 'language'.tr,
          ),
        if (showThemeToggle)
          IconButton(
            icon: Icon(
              themeController.isDarkMode ? Icons.light_mode : Icons.dark_mode,
            ),
            onPressed: () => themeController.toggleTheme(),
            tooltip: 'darkMode'.tr,
          ),
        if (actions != null) ...actions!,
      ],
    );
  }
}