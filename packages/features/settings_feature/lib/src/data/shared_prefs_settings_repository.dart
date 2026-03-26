import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'settings_repository.dart';

class SharedPrefsSettingsRepository implements SettingsRepository {
  SharedPrefsSettingsRepository({required SharedPreferencesAsync preferences})
    : _preferences = preferences;

  static const _themeModeKey = 'theme_mode';
  static const _localeTagKey = 'locale_tag';
  static const _legacyLocaleCodeKey = 'locale_code';

  final SharedPreferencesAsync _preferences;

  @override
  Future<ThemeMode> loadThemeMode() async {
    final value = await _preferences.getString(_themeModeKey);

    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  @override
  Future<void> saveThemeMode(ThemeMode themeMode) {
    final value = switch (themeMode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };

    return _preferences.setString(_themeModeKey, value);
  }

  @override
  Future<String?> loadLocaleCode() async {
    final localeTag = await _preferences.getString(_localeTagKey);
    if (localeTag != null && localeTag.isNotEmpty) {
      return localeTag;
    }

    return _preferences.getString(_legacyLocaleCodeKey);
  }

  @override
  Future<void> saveLocaleCode(String? localeCode) async {
    if (localeCode == null || localeCode.isEmpty) {
      await _preferences.remove(_localeTagKey);
      await _preferences.remove(_legacyLocaleCodeKey);
      return;
    }

    await _preferences.setString(_localeTagKey, localeCode);
    await _preferences.remove(_legacyLocaleCodeKey);
  }
}
