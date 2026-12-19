import 'package:material_ui/material_ui.dart';

class const SettingsState({
  final ThemeMode themeMode = ThemeMode.system,
  final Locale locale = const Locale('en', 'US'),
}) {
  SettingsState copyWith({ThemeMode? themeMode, Locale? locale}) =>
      SettingsState(
        themeMode: themeMode ?? this.themeMode,
        locale: locale ?? this.locale,
      );
}
