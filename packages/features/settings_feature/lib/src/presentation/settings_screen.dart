import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:component_library/component_library.dart';

import '../application/settings_cubit.dart';
import '../application/settings_failure.dart';
import '../application/settings_state.dart';
import '../l10n/settings_l10n.dart';
import '../routing/settings_routes.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingsCubit, SettingsState>(
      listenWhen: (previous, current) {
        return previous.failure != current.failure &&
            (current.failure == SettingsFailure.saveThemeMode ||
                current.failure == SettingsFailure.saveLocale);
      },
      listener: (context, state) {
        final message = switch (state.failure) {
          SettingsFailure.saveThemeMode =>
            context.settingsL10n.couldNotSaveThemeModeMessage,
          SettingsFailure.saveLocale =>
            context.settingsL10n.couldNotSaveLanguageMessage,
          _ => '',
        };

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      },
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          final l10n = context.settingsL10n;

          if (state.status == SettingsStatus.loading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          return Scaffold(
            appBar: AppBar(),
            body: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                if (state.failure == SettingsFailure.load) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.errorContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      l10n.couldNotLoadSettingsMessage,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onErrorContainer,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                SettingsSectionCard(
                  title: l10n.settingsPreferencesSectionTitle,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.themeModeLabel,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: SegmentedButton<ThemeMode>(
                              expandedInsets: EdgeInsets.zero,
                              showSelectedIcon: false,
                              segments: [
                                ButtonSegment(
                                  value: ThemeMode.system,
                                  label: Text(
                                    l10n.themeModeSystem,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: false,
                                  ),
                                ),
                                ButtonSegment(
                                  value: ThemeMode.light,
                                  label: Text(
                                    l10n.themeModeLight,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: false,
                                  ),
                                ),
                                ButtonSegment(
                                  value: ThemeMode.dark,
                                  label: Text(
                                    l10n.themeModeDark,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: false,
                                  ),
                                ),
                              ],
                              selected: {state.themeMode},
                              onSelectionChanged: (selection) {
                                context.read<SettingsCubit>().updateThemeMode(
                                  selection.first,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    SettingsActionTile(
                      title: l10n.languageLabel,
                      subtitle: _localeLabel(context, state.localeOverride),
                      onTap: () => _showLanguageDialog(context, state),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                SettingsSectionCard(
                  title: l10n.settingsAboutSectionTitle,
                  children: [
                    SettingsInfoTile(
                      title: l10n.versionLabel,
                      value: state.appVersion.isEmpty
                          ? l10n.unavailableValueLabel
                          : state.appVersion,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                SettingsSectionCard(
                  title: l10n.settingsLegalSectionTitle,
                  children: [
                    SettingsActionTile(
                      title: l10n.termsAndConditionsLabel,
                      onTap: () => context.push(
                        SettingsRoutes.legalPath(
                          SettingsLegalDocumentType.termsAndConditions.segment,
                        ),
                      ),
                    ),
                    SettingsActionTile(
                      title: l10n.privacyPolicyLabel,
                      onTap: () => context.push(
                        SettingsRoutes.legalPath(
                          SettingsLegalDocumentType.privacyPolicy.segment,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _showLanguageDialog(
    BuildContext context,
    SettingsState state,
  ) async {
    final selection = await showDialog<_LanguageSelectionResult>(
      context: context,
      builder: (dialogContext) {
        final l10n = dialogContext.settingsL10n;
        final selectedValue = _LanguageSelectionResult.fromLocale(
          state.localeOverride,
        );

        return SimpleDialog(
          title: Text(l10n.languageDialogTitle),
          children: [
            RadioGroup<_LanguageSelectionResult>(
              groupValue: selectedValue,
              onChanged: (value) => Navigator.of(dialogContext).pop(value),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile<_LanguageSelectionResult>(
                    value: const _LanguageSelectionResult.systemDefault(),
                    title: Text(l10n.languageSystemDefault),
                  ),
                  RadioListTile<_LanguageSelectionResult>(
                    value: const _LanguageSelectionResult.locale(Locale('en')),
                    title: Text(l10n.languageEnglish),
                  ),
                  RadioListTile<_LanguageSelectionResult>(
                    value: const _LanguageSelectionResult.locale(Locale('km')),
                    title: Text(l10n.languageKhmer),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );

    if (selection == null || !context.mounted) {
      return;
    }

    final selectedLocale = selection.locale;
    if (selectedLocale == state.localeOverride) {
      return;
    }

    await context.read<SettingsCubit>().updateLocale(selectedLocale);
  }

  String _localeLabel(BuildContext context, Locale? locale) {
    final l10n = context.settingsL10n;

    return switch (locale?.languageCode) {
      'en' => l10n.languageEnglish,
      'km' => l10n.languageKhmer,
      _ => l10n.languageSystemDefault,
    };
  }
}

class _LanguageSelectionResult {
  const _LanguageSelectionResult.systemDefault() : locale = null;

  const _LanguageSelectionResult.locale(this.locale);

  factory _LanguageSelectionResult.fromLocale(Locale? locale) {
    return locale == null
        ? const _LanguageSelectionResult.systemDefault()
        : _LanguageSelectionResult.locale(locale);
  }

  final Locale? locale;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is _LanguageSelectionResult && other.locale == locale;
  }

  @override
  int get hashCode => locale.hashCode;
}
