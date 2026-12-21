import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:nobel_laureates/features/settings/presentation/app_settings_cubit.dart';

void main() {
  group('AppSettingsCubit', () {
    test('starts with light theme and ru locale', () {
      final cubit = AppSettingsCubit();
      expect(cubit.state.themeMode, ThemeMode.light);
      expect(cubit.state.locale.languageCode, 'ru');
      cubit.close();
    });

    test('toggleTheme switches between light and dark', () {
      final cubit = AppSettingsCubit();
      cubit.toggleTheme();
      expect(cubit.state.themeMode, ThemeMode.dark);
      cubit.toggleTheme();
      expect(cubit.state.themeMode, ThemeMode.light);
      cubit.close();
    });

    test('toggleLocale switches between ru and en', () {
      final cubit = AppSettingsCubit();
      cubit.toggleLocale();
      expect(cubit.state.locale.languageCode, 'en');
      cubit.toggleLocale();
      expect(cubit.state.locale.languageCode, 'ru');
      cubit.close();
    });
  });
}
