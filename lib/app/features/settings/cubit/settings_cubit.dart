import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tinh_app/l10n/app_localizations.dart';

import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit(this._prefs)
    : super(
        SettingsState(themeMode: _read(_prefs), locale: _readLocale(_prefs)),
      );

  static const _key = 'theme_mode';
  static const _localeKey = 'locale';
  final SharedPreferences _prefs;

  static ThemeMode _read(SharedPreferences prefs) {
    final saved = prefs.getString(_key);
    return ThemeMode.values.where((m) => m.name == saved).firstOrNull ??
        ThemeMode.system;
  }

  static Locale _readLocale(SharedPreferences prefs) {
    final saved = prefs.getString(_localeKey);
    return AppLocalizations.supportedLocales
            .where((l) => l.languageCode == saved)
            .firstOrNull ??
        const Locale('en', 'US');
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(state.copyWith(themeMode: mode));
    await _prefs.setString(_key, mode.name);
  }

  Future<void> setLocale(Locale locale) async {
    emit(state.copyWith(locale: locale));
    await _prefs.setString(_localeKey, locale.languageCode);
  }
}
