import 'package:explore_feature/explore_feature.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_feature/home_feature.dart';
import 'package:settings_feature/settings_feature.dart';

import 'package:app_template/src/app/app.dart';
import 'package:app_template/src/app/di/service_locator.dart';
import 'package:app_template/src/app/router/app_router.dart';

class FakeSettingsRepository implements SettingsRepository {
  ThemeMode themeMode = ThemeMode.system;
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

class FakeExploreRepository implements ExploreRepository {
  @override
  Future<List<ExploreHighlight>> fetchHighlights() async => const [];

  @override
  Future<ExploreSuggestionReceipt> uploadSuggestion(
    ExploreSuggestionUploadRequest request,
  ) async {
    return const ExploreSuggestionReceipt(
      id: 1,
      userId: 1,
      title: 'Suggestion',
      description: 'Uploaded from a test',
    );
  }

  @override
  void cancelPendingRequests() {}
}

class FakeSettingsAppInfoRepository implements SettingsAppInfoRepository {
  @override
  Future<String> loadAppVersion() async => '0.1.0';
}

Widget buildTestApp() {
  return RepositoryProvider<SettingsRepository>.value(
    value: sl<SettingsRepository>(),
    child: BlocProvider<SettingsCubit>(
      lazy: false,
      create: (context) => SettingsCubit(
        repository: context.read<SettingsRepository>(),
        appInfoRepository: FakeSettingsAppInfoRepository(),
        legalDocuments: SettingsLegalDocuments(
          termsAndConditionsUrl: Uri.parse('https://example.com/terms'),
          privacyPolicyUrl: Uri.parse('https://example.com/privacy'),
        ),
      )..load(),
      child: const AppTemplate(),
    ),
  );
}

void main() {
  setUp(() async {
    await sl.reset();
    appRouter.go(HomeRoutes.root);
    sl
      ..registerLazySingleton<SettingsRepository>(FakeSettingsRepository.new)
      ..registerLazySingleton<ExploreRepository>(FakeExploreRepository.new);
  });

  tearDown(() async {
    await sl.reset();
  });

  testWidgets('renders the app tab bar on the initial route', (tester) async {
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    final appBar = tester.widget<AppBar>(find.byType(AppBar));

    expect(appBar.title, isNull);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Hi, Flutter user!'), findsOneWidget);
  });

  testWidgets('feature routes can hide the app tab bar', (tester) async {
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Open sample details'));
    await tester.pumpAndSettle();

    expect(find.text('Sample details'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('routing to explore builds the feature-owned branch', (
    tester,
  ) async {
    await tester.pumpWidget(buildTestApp());
    await tester.pumpAndSettle();

    appRouter.go(ExploreRoutes.root);
    await tester.pumpAndSettle();

    final appBar = tester.widget<AppBar>(find.byType(AppBar));

    expect(appBar.title, isNull);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Remote Highlights'), findsOneWidget);
  });
}
