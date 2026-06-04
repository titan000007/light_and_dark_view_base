import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:welcome_boats/main.dart';
import 'package:welcome_boats/utils/shared_preferences.dart';

class ThemeService {
  static final ThemeService _instance = ThemeService._internal();
  factory ThemeService() => _instance;
  ThemeService._internal();

  final String _key = SpUtil.themeMode;

  /// Get the theme mode from storage, default is system
  ThemeMode get theme {
    String? value = sp?.getString(_key);
    if (value == 'dark') return ThemeMode.dark;
    if (value == 'light') return ThemeMode.light;
    return ThemeMode.system;
  }

  /// Change and save theme mode
  void updateThemeMode(ThemeMode mode) {
    Get.changeThemeMode(mode);
    _saveTheme(mode);
  }

  /// Save theme mode to storage
  void _saveTheme(ThemeMode mode) {
    String value = 'system';
    if (mode == ThemeMode.dark) value = 'dark';
    if (mode == ThemeMode.light) value = 'light';
    sp?.putString(_key, value);
  }

  /// Show a dialog to select theme mode (like WhatsApp)
  void showThemeSelectionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Choose Theme'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<ThemeMode>(
                title: const Text('Light'),
                value: ThemeMode.light,
                groupValue: theme,
                onChanged: (mode) {
                  updateThemeMode(mode!);
                  Navigator.of(context).pop();
                },
              ),
              RadioListTile<ThemeMode>(
                title: const Text('Dark'),
                value: ThemeMode.dark,
                groupValue: theme,
                onChanged: (mode) {
                  updateThemeMode(mode!);
                  Navigator.of(context).pop();
                },
              ),
              RadioListTile<ThemeMode>(
                title: const Text('System default'),
                value: ThemeMode.system,
                groupValue: theme,
                onChanged: (mode) {
                  updateThemeMode(mode!);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
