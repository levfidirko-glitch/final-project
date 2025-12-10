import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SettingsState extends Equatable {
  final bool isDark;
  final Locale locale;

  const SettingsState({
    required this.isDark,
    required this.locale,
  });

  SettingsState copyWith({bool? isDark, Locale? locale}) {
    return SettingsState(
      isDark: isDark ?? this.isDark,
      locale: locale ?? this.locale,
    );
  }

  @override
  List<Object?> get props => [isDark, locale.languageCode];
}
