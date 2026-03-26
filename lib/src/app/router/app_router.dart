import 'package:explore_feature/explore_feature.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:home_feature/home_feature.dart';
import 'package:settings_feature/settings_feature.dart';

import '../di/service_locator.dart';
import '../shell/app_shell_branch_definition.dart';
import '../shell/app_shell_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'homeNav');
final _exploreNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'exploreNav',
);
final _settingsNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'settingsNav',
);

List<AppShellBranchDefinition> _buildShellBranches() {
  return [
    AppShellBranchDefinition(
      branch: buildHomeBranch(navigatorKey: _homeNavigatorKey),
      tab: const AppShellTab(
        icon: Icons.home_outlined,
        selectedIcon: Icons.home,
        label: AppShellTabLabel.home,
      ),
      isTabBarVisibleForLocation: isHomeTabBarVisibleForLocation,
    ),
    AppShellBranchDefinition(
      branch: buildExploreBranch(
        navigatorKey: _exploreNavigatorKey,
        repository: () => sl<ExploreRepository>(),
      ),
      tab: const AppShellTab(
        icon: Icons.explore_outlined,
        selectedIcon: Icons.explore,
        label: AppShellTabLabel.explore,
      ),
      isTabBarVisibleForLocation: isExploreTabBarVisibleForLocation,
    ),
    AppShellBranchDefinition(
      branch: buildSettingsBranch(navigatorKey: _settingsNavigatorKey),
      tab: const AppShellTab(
        icon: Icons.settings_outlined,
        selectedIcon: Icons.settings,
        label: AppShellTabLabel.settings,
      ),
      isTabBarVisibleForLocation: isSettingsTabBarVisibleForLocation,
    ),
  ];
}

GoRouter createAppRouter() {
  final shellBranches = _buildShellBranches();
  final tabs = shellBranches
      .map((branch) => branch.tab)
      .toList(growable: false);
  final branches = shellBranches
      .map((branch) => branch.branch)
      .toList(growable: false);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: HomeRoutes.root,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          final currentLocation = state.uri.path;
          final currentBranch = shellBranches[navigationShell.currentIndex];

          return AppShellScreen(
            navigationShell: navigationShell,
            tabs: tabs,
            showTabBar: currentBranch.isTabBarVisibleForLocation(
              currentLocation,
            ),
          );
        },
        branches: branches,
      ),
    ],
  );
}

final appRouter = createAppRouter();
