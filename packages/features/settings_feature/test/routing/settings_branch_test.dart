import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:settings_feature/settings_feature.dart';

void main() {
  group('settings branch', () {
    test('builds the expected root route', () {
      final branch = buildSettingsBranch(
        navigatorKey: GlobalKey<NavigatorState>(),
      );

      final rootRoute = branch.routes.single as GoRoute;

      expect(rootRoute.path, SettingsRoutes.root);
      expect(
        (rootRoute.routes.single as GoRoute).path,
        '${SettingsRoutes.legalSegment}/:${SettingsRoutes.legalDocumentPathParameter}',
      );
    });

    test('keeps the app tab bar visible on its root route', () {
      expect(isSettingsTabBarVisibleForLocation(SettingsRoutes.root), isTrue);
    });

    test('hides the app tab bar on legal document routes', () {
      expect(
        isSettingsTabBarVisibleForLocation(
          SettingsRoutes.legalPath(
            SettingsLegalDocumentType.termsAndConditions.segment,
          ),
        ),
        isFalse,
      );
    });
  });
}
