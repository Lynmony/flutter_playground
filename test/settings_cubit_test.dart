import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:settings_feature/settings_feature.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

class MockSettingsAppInfoRepository extends Mock
    implements SettingsAppInfoRepository {}

void main() {
  late MockSettingsRepository repository;
  late MockSettingsAppInfoRepository appInfoRepository;

  final legalDocuments = SettingsLegalDocuments(
    termsAndConditionsUrl: Uri.parse('https://example.com/terms'),
    privacyPolicyUrl: Uri.parse('https://example.com/privacy'),
  );

  setUpAll(() {
    registerFallbackValue(ThemeMode.system);
  });

  setUp(() {
    repository = MockSettingsRepository();
    appInfoRepository = MockSettingsAppInfoRepository();
    when(() => repository.loadLocaleCode()).thenAnswer((_) async => null);
    when(() => repository.saveThemeMode(any())).thenAnswer((_) async {});
    when(() => repository.saveLocaleCode(any())).thenAnswer((_) async {});
    when(
      () => appInfoRepository.loadAppVersion(),
    ).thenAnswer((_) async => '0.1.0');
  });

  blocTest<SettingsCubit, SettingsState>(
    'load emits ready state with saved theme mode, locale, and version',
    setUp: () {
      when(
        () => repository.loadThemeMode(),
      ).thenAnswer((_) async => ThemeMode.dark);
      when(() => repository.loadLocaleCode()).thenAnswer((_) async => 'km');
    },
    build: () => SettingsCubit(
      repository: repository,
      appInfoRepository: appInfoRepository,
      legalDocuments: legalDocuments,
    ),
    act: (cubit) => cubit.load(),
    expect: () => [
      const SettingsState(
        status: SettingsStatus.ready,
        themeMode: ThemeMode.dark,
        localeOverride: Locale('km'),
        appVersion: '0.1.0',
        termsAndConditionsUrl: 'https://example.com/terms',
        privacyPolicyUrl: 'https://example.com/privacy',
      ),
    ],
  );

  blocTest<SettingsCubit, SettingsState>(
    'load restores a saved locale tag with region subtags',
    setUp: () {
      when(
        () => repository.loadThemeMode(),
      ).thenAnswer((_) async => ThemeMode.system);
      when(() => repository.loadLocaleCode()).thenAnswer((_) async => 'en-US');
    },
    build: () => SettingsCubit(
      repository: repository,
      appInfoRepository: appInfoRepository,
      legalDocuments: legalDocuments,
    ),
    act: (cubit) => cubit.load(),
    expect: () => [
      const SettingsState(
        status: SettingsStatus.ready,
        localeOverride: Locale.fromSubtags(
          languageCode: 'en',
          countryCode: 'US',
        ),
        appVersion: '0.1.0',
        termsAndConditionsUrl: 'https://example.com/terms',
        privacyPolicyUrl: 'https://example.com/privacy',
      ),
    ],
  );

  blocTest<SettingsCubit, SettingsState>(
    'updateLocale persists the selected locale as a full locale tag',
    build: () => SettingsCubit(
      repository: repository,
      appInfoRepository: appInfoRepository,
      legalDocuments: legalDocuments,
    ),
    act: (cubit) => cubit.updateLocale(
      const Locale.fromSubtags(languageCode: 'en', countryCode: 'US'),
    ),
    expect: () => const [
      SettingsState(
        localeOverride: Locale.fromSubtags(
          languageCode: 'en',
          countryCode: 'US',
        ),
      ),
    ],
    verify: (_) {
      verify(() => repository.saveLocaleCode('en-US')).called(1);
    },
  );
}
