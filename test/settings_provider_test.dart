import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasheer/features/settings/presentation/settings_provider.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('defaults to Arabic and system theme', () async {
    final provider = SettingsProvider(await SharedPreferences.getInstance());
    expect(provider.locale.languageCode, 'ar');
    expect(provider.themeMode, ThemeMode.system);
  });

  test('persists locale and theme changes', () async {
    final prefs = await SharedPreferences.getInstance();
    final provider = SettingsProvider(prefs);
    await provider.setLocale(const Locale('en'));
    await provider.setThemeMode(ThemeMode.dark);
    final reloaded = SettingsProvider(prefs);
    expect(reloaded.locale.languageCode, 'en');
    expect(reloaded.themeMode, ThemeMode.dark);
  });
}
