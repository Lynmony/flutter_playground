import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

enum AppShellTabLabel { home, explore, settings }

class AppShellTab {
  const AppShellTab({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final AppShellTabLabel label;
  final IconData icon;
  final IconData selectedIcon;
}

class AppShellBranchDefinition {
  const AppShellBranchDefinition({
    required this.branch,
    required this.tab,
    required this.isTabBarVisibleForLocation,
  });

  final StatefulShellBranch branch;
  final AppShellTab tab;
  final bool Function(String location) isTabBarVisibleForLocation;
}
