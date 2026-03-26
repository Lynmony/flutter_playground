// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'explore_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Khmer Central Khmer (`km`).
class ExploreLocalizationsKm extends ExploreLocalizations {
  ExploreLocalizationsKm([String locale = 'km']) : super(locale);

  @override
  String get exploreTitle => 'រុករក';

  @override
  String get remoteHighlightsTitle => 'ចំណុចសំខាន់ពីចម្ងាយ';

  @override
  String get exploreDescription =>
      'ផ្ទាំងនេះគឺជាគំរូយោងសម្រាប់លំហូរការងារ Dio networking។';

  @override
  String get retryButtonLabel => 'ព្យាយាមម្តងទៀត';

  @override
  String get noHighlightsAvailableMessage =>
      'មិនទាន់មានចំណុចសំខាន់ណាមួយនៅឡើយទេ។';

  @override
  String get couldNotLoadHighlightsMessage =>
      'មិនអាចផ្ទុកចំណុចសំខាន់សម្រាប់រុករកបានទេ។';

  @override
  String get couldNotUploadSuggestionMessage => 'មិនអាចផ្ទុកសំណើណែនាំឡើងបានទេ។';

  @override
  String get requestCancelledMessage => 'សំណើត្រូវបានបោះបង់។';
}
