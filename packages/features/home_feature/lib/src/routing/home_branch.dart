import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../home_screen.dart';
import '../sample_details_screen.dart';
import 'home_routes.dart';

StatefulShellBranch buildHomeBranch({
  required GlobalKey<NavigatorState> navigatorKey,
}) {
  return StatefulShellBranch(
    navigatorKey: navigatorKey,
    routes: [
      GoRoute(
        path: HomeRoutes.root,
        builder: (context, state) => HomeScreen(
          onOpenDetailsTap: () => context.push(HomeRoutes.sampleDetailsPath),
        ),
        routes: [
          GoRoute(
            path: HomeRoutes.sampleDetailsSegment,
            builder: (context, state) => const SampleDetailsScreen(),
          ),
        ],
      ),
    ],
  );
}

bool isHomeTabBarVisibleForLocation(String location) {
  final normalizedLocation = Uri.parse(location).path;

  return normalizedLocation != HomeRoutes.sampleDetailsPath;
}
