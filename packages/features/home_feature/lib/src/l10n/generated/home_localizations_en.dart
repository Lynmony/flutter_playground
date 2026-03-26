// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'home_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class HomeLocalizationsEn extends HomeLocalizations {
  HomeLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get homeTitle => 'Home';

  @override
  String get homeOverviewTabLabel => 'Overview';

  @override
  String get homeExamplesTabLabel => 'Examples';

  @override
  String get homeOverviewDescription =>
      'This is the overview tab inside the Home feature.';

  @override
  String get openSampleDetailsButtonLabel => 'Open sample details';

  @override
  String get homeExamplesDescription =>
      'Use this tab for local feature subsections, not for app-level navigation.';

  @override
  String get sampleDetailsTitle => 'Sample details';

  @override
  String get sampleDetailsDescription =>
      'Replace this screen with a real feature later.';

  @override
  String get sampleUserName => 'Flutter user';

  @override
  String signedInUserGreeting(String username) {
    return 'Hi, $username!';
  }
}
