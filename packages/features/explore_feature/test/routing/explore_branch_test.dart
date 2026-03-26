import 'package:explore_feature/explore_feature.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  group('explore branch', () {
    test('builds the expected root route', () {
      final branch = buildExploreBranch(
        navigatorKey: GlobalKey<NavigatorState>(),
        repository: () => throw UnimplementedError(),
      );

      final rootRoute = branch.routes.single as GoRoute;

      expect(rootRoute.path, ExploreRoutes.root);
    });

    test('keeps the app tab bar visible on its root route', () {
      expect(isExploreTabBarVisibleForLocation(ExploreRoutes.root), isTrue);
    });
  });
}
