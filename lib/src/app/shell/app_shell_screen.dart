import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_shell_branch_definition.dart';
import 'app_tab_bar.dart';

class AppShellScreen extends StatelessWidget {
  const AppShellScreen({
    required this.navigationShell,
    required this.tabs,
    required this.showTabBar,
    super.key,
  });

  final StatefulNavigationShell navigationShell;
  final List<AppShellTab> tabs;
  final bool showTabBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: showTabBar
          ? AppTabBar(
              currentIndex: navigationShell.currentIndex,
              tabs: tabs,
              onDestinationSelected: (index) {
                navigationShell.goBranch(
                  index,
                  initialLocation: index == navigationShell.currentIndex,
                );
              },
            )
          : null,
    );
  }
}
