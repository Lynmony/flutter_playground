// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'settings_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SettingsLocalizationsEn extends SettingsLocalizations {
  SettingsLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsPreferencesSectionTitle => 'Preferences';

  @override
  String get settingsAboutSectionTitle => 'About';

  @override
  String get settingsLegalSectionTitle => 'Legal';

  @override
  String get themeModeLabel => 'Theme mode';

  @override
  String get themeModeSystem => 'System';

  @override
  String get themeModeLight => 'Light';

  @override
  String get themeModeDark => 'Dark';

  @override
  String get languageLabel => 'App language';

  @override
  String get languageSystemDefault => 'System default';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageKhmer => 'Khmer';

  @override
  String get versionLabel => 'App version';

  @override
  String get termsAndConditionsLabel => 'Terms and Conditions';

  @override
  String get privacyPolicyLabel => 'Privacy Policy';

  @override
  String get legalScreenLoadingLabel => 'Loading document...';

  @override
  String get unavailableValueLabel => 'Unavailable';

  @override
  String get languageDialogTitle => 'Choose app language';

  @override
  String get couldNotLoadSettingsMessage =>
      'Could not load saved settings. Using defaults.';

  @override
  String get couldNotSaveThemeModeMessage => 'Could not save theme mode.';

  @override
  String get couldNotSaveLanguageMessage => 'Could not save app language.';
}
