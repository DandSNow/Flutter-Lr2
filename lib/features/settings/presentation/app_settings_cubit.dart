import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app_settings_state.dart';

class AppSettingsCubit extends Cubit<AppSettingsState> {
  AppSettingsCubit()
      : super(
          const AppSettingsState(
            themeMode: ThemeMode.light,
            locale: Locale('ru'),
          ),
        );

  void toggleTheme() {
    final next =
        state.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(state.copyWith(themeMode: next));
  }

  void toggleLocale() {
    final next = state.locale.languageCode == 'ru'
        ? const Locale('en')
        : const Locale('ru');
    emit(state.copyWith(locale: next));
  }
}
