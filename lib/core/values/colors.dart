import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryColor = Color(0xFF1a365d);
  static const Color primaryDark = Color(0xFF0f2040);
  static const Color primaryLight = Color(0xFF2a4a7f);

  // Secondary Colors
  static const Color secondaryColor = Color(0xFF2d3748);

  // Accent Colors
  static const Color accentColor = Color(0xFFd69e2e);
  static const Color accentDark = Color(0xFFb5821f);
  static const Color accentLight = Color(0xFFecc94b);

  // Light Colors
  static const Color lightColor = Color(0xFFf7fafc);
  static const Color grayLight = Color(0xFFe2e8f0);
  static const Color grayColor = Color(0xFFcbd5e0);
  static const Color darkGray = Color(0xFF718096);

  // Status Colors
  static const Color successColor = Color(0xFF38a169);
  static const Color warningColor = Color(0xFFdd6b20);
  static const Color dangerColor = Color(0xFFe53e3e);
  static const Color infoColor = Color(0xFF3182ce);

  // Dark Mode Colors
  static const Color darkBg = Color(0xFF1a1a1a);
  static const Color darkCard = Color(0xFF2d2d2d);
  static const Color darkText = Color(0xFFe9ecef);

  // Status Backgrounds
  static Color get pendingBg => warningColor.withOpacity(0.15);
  static Color get confirmedBg => successColor.withOpacity(0.15);
  static Color get cancelledBg => dangerColor.withOpacity(0.15);
  static Color get activeBg => successColor.withOpacity(0.15);
  static Color get blockedBg => dangerColor.withOpacity(0.15);

  // Gradients
  static LinearGradient get primaryGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryColor, primaryDark],
  );
}