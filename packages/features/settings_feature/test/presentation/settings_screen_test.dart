import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:settings_feature/settings_feature.dart';

class FakeSettingsRepository implements SettingsRepository {
  FakeSettingsRepository({this.themeMode = ThemeMode.system, this.localeCode});

  ThemeMode themeMode;
  String? localeCode;

  @override
  Future<ThemeMode> loadThemeMode() async => themeMode;

  @override
  Future<String?> loadLocaleCode() async => localeCode;

  @override
  Future<void> saveThemeMode(ThemeMode themeMode) async {
    this.themeMode = themeMode;
  }

  @override
  Future<void> saveLocaleCode(String? localeCode) async {
    this.localeCode = localeCode;
  }
}

class FakeSettingsAppInfoRepository implements SettingsAppInfoRepository {
  @override
  Future<String> loadAppVersion() async => '0.1.0';
}

Widget _buildTestApp({required SettingsCubit cubit, Locale? locale}) {
  return MaterialApp(
    locale: locale,
    supportedLocales: const [Locale('en'), Locale('km')],
    localizationsDelegates: const [
      SettingsLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: BlocProvider.value(value: cubit, child: const SettingsScreen()),
  );
}

void main() {
  late FakeSettingsRepository repository;
  late SettingsCubit cubit;

  final legalDocuments = SettingsLegalDocuments(
    termsAndConditionsUrl: Uri.parse('https://example.com/terms'),
    privacyPolicyUrl: Uri.parse('https://example.com/privacy'),
  );

  setUp(() {
    repository = FakeSettingsRepository();
    cubit = SettingsCubit(
      repository: repository,
      appInfoRepository: FakeSettingsAppInfoRepository(),
      legalDocuments: legalDocuments,
    );
  });

  testWidgets('renders settings sections and app version', (tester) async {
    await tester.pumpWidget(_buildTestApp(cubit: cubit));
    await cubit.load();
    await tester.pumpAndSettle();

    final appBar = tester.widget<AppBar>(find.byType(AppBar));

    expect(appBar.title, isNull);
    expect(find.text('Preferences'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Legal'), findsOneWidget);
    expect(find.text('0.1.0'), findsOneWidget);
  });

  testWidgets(
    'theme mode segmented button keeps a stable label layout and persists changes',
    (tester) async {
      await tester.pumpWidget(_buildTestApp(cubit: cubit));
      await cubit.load();
      await tester.pumpAndSettle();

      final segmentedButton = tester.widget<SegmentedButton<ThemeMode>>(
        find.byType(SegmentedButton<ThemeMode>),
      );

      expect(segmentedButton.expandedInsets, EdgeInsets.zero);
      expect(segmentedButton.showSelectedIcon, isFalse);

      await tester.tap(find.text('Dark'));
      await tester.pumpAndSettle();

      expect(repository.themeMode, ThemeMode.dark);
      expect(find.byIcon(Icons.check), findsNothing);
    },
  );

  testWidgets('opens the language dialog and persists the selected locale', (
    tester,
  ) async {
    await tester.pumpWidget(_buildTestApp(cubit: cubit));
    await cubit.load();
    await tester.pumpAndSettle();

    await tester.tap(find.text('App language'));
    await tester.pumpAndSettle();

    expect(find.text('Choose app language'), findsOneWidget);

    await tester.tap(find.text('Khmer'));
    await tester.pumpAndSettle();

    expect(repository.localeCode, 'km');
    expect(find.text('Khmer'), findsOneWidget);
  });

  testWidgets(
    'dismissing the language dialog does not reset the selected locale',
    (tester) async {
      repository.localeCode = 'km';

      await tester.pumpWidget(_buildTestApp(cubit: cubit));
      await cubit.load();
      await tester.pumpAndSettle();

      await tester.tap(find.text('App language'));
      await tester.pumpAndSettle();

      expect(find.text('Choose app language'), findsOneWidget);

      await tester.tapAt(const Offset(8, 8));
      await tester.pumpAndSettle();

      expect(find.text('Choose app language'), findsNothing);
      expect(repository.localeCode, 'km');
      expect(find.text('Khmer'), findsOneWidget);
    },
  );

  testWidgets('renders Khmer localized section titles', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(cubit: cubit, locale: const Locale('km')),
    );
    await cubit.load();
    await tester.pumpAndSettle();

    expect(find.text('ចំណង់ចំណូលចិត្ត'), findsOneWidget);
    expect(find.text('អំពីកម្មវិធី'), findsOneWidget);
    expect(find.text('ច្បាប់'), findsOneWidget);
  });
}
