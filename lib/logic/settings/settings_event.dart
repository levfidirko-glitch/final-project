import 'package:equatable/equatable.dart';

abstract class SettingsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SettingsLoadEvent extends SettingsEvent {}

class SettingsToggleThemeEvent extends SettingsEvent {}

class SettingsChangeLocaleEvent extends SettingsEvent {
  final String languageCode;

  SettingsChangeLocaleEvent(this.languageCode);

  @override
  List<Object?> get props => [languageCode];
}
