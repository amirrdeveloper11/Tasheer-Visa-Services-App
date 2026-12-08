import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Language and theme preferences, persisted locally.
class SettingsProvider extends ChangeNotifier {
  SettingsProvider(this._prefs)
      : _locale = Locale(_prefs.getString(_localeKey) ?? 'ar'),
        _themeMode = _decodeTheme(_prefs.getString(_themeKey));

  static const _localeKey = 'settings.locale';
  static const _themeKey = 'settings.themeMode';

  final SharedPreferences _prefs;
  Locale _locale;
  ThemeMode _themeMode;

  Locale get locale => _locale;
  ThemeMode get themeMode => _themeMode;

  Future<void> setLocale(Locale locale) async {
    if (locale == _locale) return;
    _locale = locale;
    notifyListeners();
    await _prefs.setString(_localeKey, locale.languageCode);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) return;
    _themeMode = mode;
    notifyListeners();
    await _prefs.setString(_themeKey, mode.name);
  }

  Future<void> resetToDefaults() async {
    _locale = const Locale('ar');
    _themeMode = ThemeMode.system;
    notifyListeners();
  }

  static ThemeMode _decodeTheme(String? value) => ThemeMode.values.firstWhere(
        (mode) => mode.name == value,
        orElse: () => ThemeMode.system,
      );
}
