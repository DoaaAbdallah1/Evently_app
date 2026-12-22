
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  static const String _localeKey = 'app_locale';

  final SharedPreferences _preferences;

  Locale? _locale;

  LocaleProvider(this._preferences) {
    _loadLocale();
  }

  Locale? get locale => _locale;

  // Load the saved locale, or use the device locale if no preference exists.
  void _loadLocale() {
    final savedLanguage = _preferences.getString(_localeKey);

    if (savedLanguage == null) {
      _locale = null;
      return;
    }

    _locale = Locale(savedLanguage);
  }

  // Change and persist the selected locale.
  Future<void> changeLocale(Locale newLocale) async {
    if (_locale == newLocale) return;

    _locale = newLocale;

    await _preferences.setString(
      _localeKey,
      newLocale.languageCode,
    );

    notifyListeners();
  }

  // Reset to the device language.
  Future<void> resetLocale() async {
    _locale = null;

    await _preferences.remove(_localeKey);

    notifyListeners();
  }
}
