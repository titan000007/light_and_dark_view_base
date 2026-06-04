import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppColors {
  // Check if dark mode is active
  static bool get _isDark => Get.isDarkMode;

  // 1. Primary & Secondary
  static Color get primary => _isDark ? const Color(0xFF90CAF9) : const Color(0xFF2196F3);
  static Color get secondary => _isDark ? const Color(0xFF03DAC6) : const Color(0xFF018786);

  // 2. Backgrounds
  static Color get scaffoldBg => _isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA);
  static Color get surface => _isDark ? const Color(0xFF1E1E1E) : Colors.white;
  static Color get cardBg => _isDark ? const Color(0xFF2C2C2C) : Colors.white;

  // 3. Text Colors
  static Color get textPrimary => _isDark ? Colors.white : const Color(0xFF212121);
  static Color get textSecondary => _isDark ? Colors.white70 : const Color(0xFF757575);
  static Color get textHint => _isDark ? Colors.white38 : Colors.black38;
  static Color get textOnPrimary => _isDark ? Colors.black : Colors.white;

  // 4. Borders & Dividers
  static Color get border => _isDark ? Colors.white12 : Colors.black12;
  static Color get divider => _isDark ? Colors.white10 : Colors.black12;

  // 5. Functional Colors
  static Color get error => _isDark ? const Color(0xFFffffff) : const Color(0xFFB00020);
  static Color get success => _isDark ? const Color(0xFF81C784) : const Color(0xFF4CAF50);
  static Color get warning => _isDark ? const Color(0xFFFFB74D) : const Color(0xFFFB8C00);

  // 6. Icon Colors
  static Color get iconActive => _isDark ? Colors.white : const Color(0xFF212121);
  static Color get iconInactive => _isDark ? Colors.white38 : Colors.black38;

  // 7. Button Colors
  static Color get buttonPrimary => _isDark ? const Color(0xFF90CAF9) : const Color(0xFF2196F3);
  static Color get buttonDisabled => _isDark ? Colors.white12 : Colors.black12;

  // 8. Custom Extra Colors
  static Color get shadow => _isDark ? Colors.black54 : Colors.grey.withValues(alpha: 0.2);
  static Color get chipBg => _isDark ? Colors.white12 : Colors.black12;
  static Color get inputFill => _isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05);
}
