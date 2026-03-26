import 'package:explore_feature/explore_feature.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_feature/home_feature.dart';
import 'package:settings_feature/settings_feature.dart';
import 'package:component_library/component_library.dart';

import '../l10n/app_l10n.dart';
import 'router/app_router.dart';

class AppTemplate extends StatelessWidget {
  const AppTemplate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      buildWhen: (previous, current) {
        return previous.themeMode != current.themeMode ||
            previous.localeOverride != current.localeOverride;
      },
      builder: (context, state) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          onGenerateTitle: (context) => context.appL10n.appTitle,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: state.themeMode,
          locale: state.localeOverride,
          supportedLocales: const [Locale('en'), Locale('km')],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            HomeLocalizations.delegate,
            ExploreLocalizations.delegate,
            SettingsLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          routerConfig: appRouter,
        );
      },
    );
  }
}
