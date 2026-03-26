import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../application/explore_cubit.dart';
import '../data/explore_repository.dart';
import '../presentation/explore_screen.dart';
import 'explore_routes.dart';

StatefulShellBranch buildExploreBranch({
  required GlobalKey<NavigatorState> navigatorKey,
  required ExploreRepository Function() repository,
}) {
  return StatefulShellBranch(
    navigatorKey: navigatorKey,
    routes: [
      GoRoute(
        path: ExploreRoutes.root,
        builder: (context, state) {
          final exploreRepository = repository();

          return RepositoryProvider<ExploreRepository>.value(
            value: exploreRepository,
            child: BlocProvider<ExploreCubit>(
              create: (context) =>
                  ExploreCubit(repository: context.read<ExploreRepository>())
                    ..loadHighlights(),
              child: const ExploreScreen(),
            ),
          );
        },
      ),
    ],
  );
}

bool isExploreTabBarVisibleForLocation(String location) => true;
