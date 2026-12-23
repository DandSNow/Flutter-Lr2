import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  AppPreferences._(this._prefs);

  static const _keyTheme = 'settings.theme_mode';
  static const _keyLanguage = 'settings.language_code';

  final SharedPreferencesWithCache _prefs;

  static Future<AppPreferences> create() async {
    final prefs = await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {_keyTheme, _keyLanguage},
      ),
    );
    return AppPreferences._(prefs);
  }

  ThemeMode get themeMode {
    final raw = _prefs.getString(_keyTheme);
    return raw == 'light' ? ThemeMode.light : ThemeMode.dark;
  }

  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(_keyTheme, mode == ThemeMode.light ? 'light' : 'dark');

  String get languageCode {
    final raw = _prefs.getString(_keyLanguage);
    return (raw == 'en' || raw == 'ru') ? raw! : 'ru';
  }

  Future<void> setLanguageCode(String code) =>
      _prefs.setString(_keyLanguage, code);
}
