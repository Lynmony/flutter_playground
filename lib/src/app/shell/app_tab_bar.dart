import 'package:flutter/material.dart';

import '../../l10n/app_l10n.dart';
import 'app_shell_branch_definition.dart';

class AppTabBar extends StatelessWidget {
  const AppTabBar({
    required this.currentIndex,
    required this.tabs,
    required this.onDestinationSelected,
    super.key,
  });

  final int currentIndex;
  final List<AppShellTab> tabs;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onDestinationSelected,
      destinations: [
        for (final tab in tabs)
          NavigationDestination(
            icon: Icon(tab.icon),
            selectedIcon: Icon(tab.selectedIcon),
            label: switch (tab.label) {
              AppShellTabLabel.home => context.appL10n.homeTabLabel,
              AppShellTabLabel.explore => context.appL10n.exploreTabLabel,
              AppShellTabLabel.settings => context.appL10n.settingsTabLabel,
            },
          ),
      ],
    );
  }
}
