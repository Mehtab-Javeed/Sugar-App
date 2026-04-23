import 'package:shared_preferences/shared_preferences.dart';

/// Helper class to manage theme preference using SharedPreferences.
class ThemeManager {
  static const String _themeKey = 'isDarkTheme';

  /// Saves the theme preference.
  static Future<void> setDarkTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDark);
  }

  /// Loads the theme preference.
  /// Returns false (light theme) by default.
  static Future<bool> getDarkTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_themeKey) ?? false;
  }
}
