import 'package:flutter/widgets.dart';

import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';

extension AppL10nX on BuildContext {
  AppLocalizations get appL10n => AppLocalizations.of(this)!;
}
