import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_sys/routes/app_pages.dart';
import 'core/controllers/auth_controller.dart';
import 'core/controllers/language_controller.dart';
import 'core/controllers/theme_controller.dart';
import 'core/values/colors.dart';
import 'core/values/strings.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Initialize controllers
    Get.put(AuthController(), permanent: true);
    Get.put(LanguageController(), permanent: true);
    Get.put(ThemeController(), permanent: true);

    return GetMaterialApp(
      title: 'BookEase',
      translations: AppStrings(),
      locale: const Locale('ar'),
      fallbackLocale: const Locale('en'),
      theme: ThemeData.light().copyWith(
        primaryColor: AppColors.primaryColor,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: AppColors.primaryColor,
          secondary: AppColors.accentColor,
        ),
        cardColor: Colors.white,
        scaffoldBackgroundColor: AppColors.lightColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primaryColor,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        primaryColor: AppColors.primaryColor,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: AppColors.primaryColor,
          secondary: AppColors.accentColor,
        ),
        cardColor: AppColors.darkCard,
        scaffoldBackgroundColor: AppColors.darkBg,
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.darkCard,
          elevation: 2,
        ),
      ),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.fade,
    );
  }
}