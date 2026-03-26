import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_feature/home_feature.dart';

Widget _buildTestApp(Locale locale) {
  return MaterialApp(
    locale: locale,
    supportedLocales: const [Locale('en'), Locale('km')],
    localizationsDelegates: const [
      HomeLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: HomeScreen(onOpenDetailsTap: _noop),
  );
}

void _noop() {}

void main() {
  testWidgets('renders the placeholder greeting in English', (tester) async {
    await tester.pumpWidget(_buildTestApp(const Locale('en')));

    final appBar = tester.widget<AppBar>(find.byType(AppBar));

    expect(appBar.title, isNull);
    expect(find.text('Hi, Flutter user!'), findsOneWidget);
    expect(find.text('Open sample details'), findsOneWidget);
  });

  testWidgets('renders localized Khmer copy', (tester) async {
    await tester.pumpWidget(_buildTestApp(const Locale('km')));

    expect(find.text('សួស្តី អ្នកប្រើ Flutter!'), findsOneWidget);
    expect(find.text('បើកព័ត៌មានលម្អិតគំរូ'), findsOneWidget);
  });
}
