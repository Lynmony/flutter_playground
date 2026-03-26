// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'explore_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ExploreLocalizationsEn extends ExploreLocalizations {
  ExploreLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get exploreTitle => 'Explore';

  @override
  String get remoteHighlightsTitle => 'Remote Highlights';

  @override
  String get exploreDescription =>
      'This tab is the reference implementation for the Dio networking flow.';

  @override
  String get retryButtonLabel => 'Retry';

  @override
  String get noHighlightsAvailableMessage => 'No highlights are available yet.';

  @override
  String get couldNotLoadHighlightsMessage =>
      'Could not load explore highlights.';

  @override
  String get couldNotUploadSuggestionMessage =>
      'Could not upload the suggestion.';

  @override
  String get requestCancelledMessage => 'The request was cancelled.';
}
