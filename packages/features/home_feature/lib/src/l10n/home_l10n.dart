import 'package:flutter/widgets.dart';

import 'generated/home_localizations.dart';

export 'generated/home_localizations.dart';

extension HomeL10nX on BuildContext {
  HomeLocalizations get homeL10n => HomeLocalizations.of(this)!;
}
