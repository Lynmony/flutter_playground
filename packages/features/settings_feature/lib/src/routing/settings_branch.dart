import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../application/settings_cubit.dart';
import '../presentation/settings_legal_document_screen.dart';
import '../presentation/settings_screen.dart';
import 'settings_routes.dart';

StatefulShellBranch buildSettingsBranch({
  required GlobalKey<NavigatorState> navigatorKey,
}) {
  return StatefulShellBranch(
    navigatorKey: navigatorKey,
    routes: [
      GoRoute(
        path: SettingsRoutes.root,
        builder: (context, state) => const SettingsScreen(),
        routes: [
          GoRoute(
            path:
                '${SettingsRoutes.legalSegment}/:${SettingsRoutes.legalDocumentPathParameter}',
            builder: (context, state) {
              final documentType = parseSettingsLegalDocumentType(
                state.pathParameters[SettingsRoutes.legalDocumentPathParameter],
              );

              if (documentType == null) {
                throw ArgumentError('Unknown legal document type.');
              }

              final settingsState = context.read<SettingsCubit>().state;
              final url = switch (documentType) {
                SettingsLegalDocumentType.termsAndConditions =>
                  settingsState.termsAndConditionsUrl,
                SettingsLegalDocumentType.privacyPolicy =>
                  settingsState.privacyPolicyUrl,
              };

              return SettingsLegalDocumentScreen(
                documentType: documentType,
                url: Uri.parse(url),
              );
            },
          ),
        ],
      ),
    ],
  );
}

bool isSettingsTabBarVisibleForLocation(String location) {
  final normalizedLocation = Uri.parse(location).path;

  return !normalizedLocation.startsWith('${SettingsRoutes.root}/');
}
