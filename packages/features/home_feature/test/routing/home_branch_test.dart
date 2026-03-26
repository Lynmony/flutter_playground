import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:home_feature/home_feature.dart';

void main() {
  group('home branch', () {
    test('builds the expected route tree', () {
      final branch = buildHomeBranch(navigatorKey: GlobalKey<NavigatorState>());

      final rootRoute = branch.routes.single as GoRoute;
      final detailsRoute = rootRoute.routes.single as GoRoute;

      expect(rootRoute.path, HomeRoutes.root);
      expect(detailsRoute.path, HomeRoutes.sampleDetailsSegment);
    });

    test('hides the app tab bar on the sample details screen', () {
      expect(isHomeTabBarVisibleForLocation(HomeRoutes.root), isTrue);
      expect(
        isHomeTabBarVisibleForLocation(HomeRoutes.sampleDetailsPath),
        isFalse,
      );
    });
  });
}
