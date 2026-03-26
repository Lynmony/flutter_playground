// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'home_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Khmer Central Khmer (`km`).
class HomeLocalizationsKm extends HomeLocalizations {
  HomeLocalizationsKm([String locale = 'km']) : super(locale);

  @override
  String get homeTitle => 'ទំព័រដើម';

  @override
  String get homeOverviewTabLabel => 'ទិដ្ឋភាពទូទៅ';

  @override
  String get homeExamplesTabLabel => 'ឧទាហរណ៍';

  @override
  String get homeOverviewDescription =>
      'នេះគឺជាផ្ទាំងទិដ្ឋភាពទូទៅនៅក្នុងមុខងារ Home។';

  @override
  String get openSampleDetailsButtonLabel => 'បើកព័ត៌មានលម្អិតគំរូ';

  @override
  String get homeExamplesDescription =>
      'ប្រើផ្ទាំងនេះសម្រាប់ផ្នែករងក្នុងមុខងារ មិនមែនសម្រាប់ការរុករកកម្រិតកម្មវិធីទេ។';

  @override
  String get sampleDetailsTitle => 'ព័ត៌មានលម្អិតគំរូ';

  @override
  String get sampleDetailsDescription =>
      'អេក្រង់នេះអាចជំនួសដោយមុខងារពិតនៅពេលក្រោយ។';

  @override
  String get sampleUserName => 'អ្នកប្រើ Flutter';

  @override
  String signedInUserGreeting(String username) {
    return 'សួស្តី $username!';
  }
}
