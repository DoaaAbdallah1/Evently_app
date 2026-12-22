
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'app_theme';

  final SharedPreferences _preferences;

  ThemeMode _themeMode = ThemeMode.system;

  ThemeProvider(this._preferences) {
    _loadTheme();
  }

  ThemeMode get themeMode => _themeMode;

  // Load the saved theme or use the system theme by default.
  void _loadTheme() {
    final savedTheme = _preferences.getString(_themeKey);

    if (savedTheme == null) {
      _themeMode = ThemeMode.system;
      return;
    }

    _themeMode = ThemeMode.values.firstWhere(
      (mode) => mode.name == savedTheme,
      orElse: () => ThemeMode.system,
    );
  }

  // Change and persist the selected theme.
  Future<void> changeTheme(ThemeMode mode) async {
    if (_themeMode == mode) return;

    _themeMode = mode;

    await _preferences.setString(
      _themeKey,
      mode.name,
    );

    notifyListeners();
  }

  // Reset to the device theme.
  Future<void> resetTheme() async {
    _themeMode = ThemeMode.system;

    await _preferences.remove(_themeKey);

    notifyListeners();
  }
}
