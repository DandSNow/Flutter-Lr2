import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/app_preferences.dart';
import 'app_settings_state.dart';

class AppSettingsCubit extends Cubit<AppSettingsState> {
  AppSettingsCubit(this._preferences)
    : super(
        AppSettingsState(
          themeMode: _preferences.themeMode,
          locale: Locale(_preferences.languageCode),
        ),
      );

  final AppPreferences _preferences;

  Future<void> toggleTheme() async {
    final next = state.themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    await _preferences.setThemeMode(next);
    emit(state.copyWith(themeMode: next));
  }

  Future<void> toggleLocale() async {
    final nextCode = state.locale.languageCode == 'ru' ? 'en' : 'ru';
    await _preferences.setLanguageCode(nextCode);
    emit(state.copyWith(locale: Locale(nextCode)));
  }
}
