import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:settings_feature/settings_feature.dart';

import '../app.dart';
import '../di/service_locator.dart';

class AppBootstrap extends StatelessWidget {
  const AppBootstrap({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<SettingsRepository>.value(
      value: sl<SettingsRepository>(),
      child: BlocProvider<SettingsCubit>(
        lazy: false,
        create: (context) => SettingsCubit(
          repository: context.read<SettingsRepository>(),
          appInfoRepository: sl<SettingsAppInfoRepository>(),
          legalDocuments: sl<SettingsLegalDocuments>(),
        )..load(),
        child: const AppTemplate(),
      ),
    );
  }
}
