import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider untuk mengelola tema aplikasi (light/dark mode)
class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  late SharedPreferences _preferences;

  bool get isDarkMode => _isDarkMode;

  /// Inisialisasi provider
  Future<void> init() async {
    _preferences = await SharedPreferences.getInstance();
    _isDarkMode = _preferences.getBool('isDarkMode') ?? false;
    notifyListeners();
  }

  /// Toggle dark mode
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    _preferences.setBool('isDarkMode', _isDarkMode);
    notifyListeners();
  }

  /// Set dark mode
  void setDarkMode(bool isDark) {
    _isDarkMode = isDark;
    _preferences.setBool('isDarkMode', isDark);
    notifyListeners();
  }
}
