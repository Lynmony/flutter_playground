import 'package:flutter/widgets.dart';

import 'generated/settings_localizations.dart';

export 'generated/settings_localizations.dart';

extension SettingsL10nX on BuildContext {
  SettingsLocalizations get settingsL10n => SettingsLocalizations.of(this)!;
}
