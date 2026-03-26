import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:app_template/src/l10n/app_l10n.dart';
import 'package:app_template/src/app/shell/app_shell_branch_definition.dart';
import 'package:app_template/src/app/shell/app_tab_bar.dart';

Widget _buildTestApp({
  required List<AppShellTab> tabs,
  required ValueChanged<int> onDestinationSelected,
  Locale? locale,
}) {
  return MaterialApp(
    locale: locale,
    supportedLocales: const [Locale('en'), Locale('km')],
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: Scaffold(
      bottomNavigationBar: AppTabBar(
        currentIndex: 0,
        tabs: tabs,
        onDestinationSelected: onDestinationSelected,
      ),
    ),
  );
}

void main() {
  testWidgets('renders destinations and forwards tab selection', (
    tester,
  ) async {
    int? selectedIndex;

    const tabs = [
      AppShellTab(
        label: AppShellTabLabel.home,
        icon: Icons.home_outlined,
        selectedIcon: Icons.home,
      ),
      AppShellTab(
        label: AppShellTabLabel.explore,
        icon: Icons.explore_outlined,
        selectedIcon: Icons.explore,
      ),
      AppShellTab(
        label: AppShellTabLabel.settings,
        icon: Icons.settings_outlined,
        selectedIcon: Icons.settings,
      ),
    ];

    await tester.pumpWidget(
      _buildTestApp(
        tabs: tabs,
        onDestinationSelected: (index) {
          selectedIndex = index;
        },
      ),
    );

    final navigationBar = find.byType(NavigationBar);

    expect(
      find.descendant(of: navigationBar, matching: find.text('Home')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navigationBar, matching: find.text('Explore')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navigationBar, matching: find.text('Settings')),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(of: navigationBar, matching: find.text('Explore')),
    );
    await tester.pumpAndSettle();

    expect(selectedIndex, 1);
  });

  testWidgets('renders localized Khmer tab labels', (tester) async {
    const tabs = [
      AppShellTab(
        label: AppShellTabLabel.home,
        icon: Icons.home_outlined,
        selectedIcon: Icons.home,
      ),
      AppShellTab(
        label: AppShellTabLabel.explore,
        icon: Icons.explore_outlined,
        selectedIcon: Icons.explore,
      ),
      AppShellTab(
        label: AppShellTabLabel.settings,
        icon: Icons.settings_outlined,
        selectedIcon: Icons.settings,
      ),
    ];

    await tester.pumpWidget(
      _buildTestApp(
        tabs: tabs,
        onDestinationSelected: (_) {},
        locale: const Locale('km'),
      ),
    );

    expect(find.text('ទំព័រដើម'), findsOneWidget);
    expect(find.text('រុករក'), findsOneWidget);
    expect(find.text('ការកំណត់'), findsOneWidget);
  });
}
