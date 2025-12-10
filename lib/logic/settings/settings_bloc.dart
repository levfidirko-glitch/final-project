import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc()
      : super(const SettingsState(
          isDark: false,
          locale: Locale('en'),
        )) {
    on<SettingsLoadEvent>(_onLoad);
    on<SettingsToggleThemeEvent>(_onToggleTheme);
    on<SettingsChangeLocaleEvent>(_onChangeLocale);
  }

  Future<void> _onLoad(
      SettingsLoadEvent event, Emitter<SettingsState> emit) async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool('isDark') ?? false;
    final lang = prefs.getString('lang') ?? 'en';
    emit(SettingsState(isDark: isDark, locale: Locale(lang)));
  }

  Future<void> _onToggleTheme(
      SettingsToggleThemeEvent event, Emitter<SettingsState> emit) async {
    final newState = state.copyWith(isDark: !state.isDark);
    emit(newState);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDark', newState.isDark);
  }

  Future<void> _onChangeLocale(
      SettingsChangeLocaleEvent event, Emitter<SettingsState> emit) async {
    final newState = state.copyWith(locale: Locale(event.languageCode));
    emit(newState);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lang', event.languageCode);
  }
}
