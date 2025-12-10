import 'package:flutter/widgets.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    )!;
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'login': 'Login',
      'create_account': 'Create account',
      'email': 'Email',
      'password': 'Password',
      'news': 'News',
      'animation': 'Animation',
      'map': 'Map',
      'qr': 'QR',
      'settings': 'Settings',
      'dark_theme': 'Dark theme',
      'language': 'Language',
      'scan_qr': 'Scan QR code',
      'scan_result': 'Scan result',
      'logout': 'Logout',
    },
    'ru': {
      'login': 'Войти',
      'create_account': 'Создать аккаунт',
      'email': 'Эл. почта',
      'password': 'Пароль',
      'news': 'Новости',
      'animation': 'Анимация',
      'map': 'Карта',
      'qr': 'QR',
      'settings': 'Настройки',
      'dark_theme': 'Тёмная тема',
      'language': 'Язык',
      'scan_qr': 'Сканируйте QR-код',
      'scan_result': 'Результат сканирования',
      'logout': 'Выйти',
    },
  };

  String t(String key) {
    return _localizedValues[locale.languageCode]?[key] ??
        _localizedValues['en']![key] ??
        key;
  }
}
