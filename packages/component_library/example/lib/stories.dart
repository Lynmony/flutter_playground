import 'package:component_library/component_library.dart';
import 'package:flutter/material.dart';
import 'package:storybook_flutter/storybook_flutter.dart';

List<Story> buildStories() {
  return [
    Story(
      name: 'Foundation/Theme Preview',
      description: 'Show the shared light and dark themes side-by-side.',
      builder: (context) => const _ThemePreviewStory(),
    ),
    Story(
      name: 'Buttons/AppPrimaryButton',
      description: 'Preview the shared filled button with knobs.',
      builder: (context) {
        final label = context.knobs.text(label: 'Label', initial: 'Continue');
        final isEnabled = context.knobs.boolean(
          label: 'Enabled',
          initial: true,
        );

        return Scaffold(
          appBar: AppBar(
            toolbarHeight: kToolbarHeight,
            title: const Text('AppPrimaryButton'),
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: AppPrimaryButton(
                  label: label,
                  onPressed: isEnabled ? () {} : null,
                ),
              ),
            ),
          ),
        );
      },
    ),
    Story(
      name: 'Settings/Action Tile',
      description: 'Preview the shared tappable settings row.',
      builder: (context) {
        final title = context.knobs.text(
          label: 'Title',
          initial: 'App language',
        );
        final subtitle = context.knobs.text(
          label: 'Subtitle',
          initial: 'English',
        );
        final enabled = context.knobs.boolean(label: 'Enabled', initial: true);

        return Scaffold(
          appBar: AppBar(
            toolbarHeight: kToolbarHeight,
            title: const Text('SettingsActionTile'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: SettingsSectionCard(
              title: 'Preferences',
              children: [
                SettingsActionTile(
                  title: title,
                  subtitle: subtitle.isEmpty ? null : subtitle,
                  onTap: enabled ? () {} : null,
                ),
              ],
            ),
          ),
        );
      },
    ),
    Story(
      name: 'Settings/Info Tile',
      description: 'Preview the read-only settings info row.',
      builder: (context) {
        final title = context.knobs.text(
          label: 'Title',
          initial: 'App version',
        );
        final value = context.knobs.text(label: 'Value', initial: '0.1.0');

        return Scaffold(
          appBar: AppBar(
            toolbarHeight: kToolbarHeight,
            title: const Text('SettingsInfoTile'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: SettingsSectionCard(
              title: 'About',
              children: [SettingsInfoTile(title: title, value: value)],
            ),
          ),
        );
      },
    ),
    Story(
      name: 'Settings/Section Card',
      description: 'Preview grouped settings content.',
      builder: (context) {
        final title = context.knobs.text(label: 'Title', initial: 'Legal');
        final description = context.knobs.text(
          label: 'Description',
          initial: 'External documents and policies.',
        );

        return Scaffold(
          appBar: AppBar(
            toolbarHeight: kToolbarHeight,
            title: const Text('SettingsSectionCard'),
          ),
          body: Padding(
            padding: const EdgeInsets.all(24),
            child: SettingsSectionCard(
              title: title,
              description: description.isEmpty ? null : description,
              children: const [
                SettingsActionTile(title: 'Terms and Conditions'),
                SettingsActionTile(title: 'Privacy Policy'),
              ],
            ),
          ),
        );
      },
    ),
  ];
}

class _ThemePreviewStory extends StatelessWidget {
  const _ThemePreviewStory();

  @override
  Widget build(BuildContext context) {
    final lightTheme = AppTheme.light();
    final darkTheme = AppTheme.dark();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: kToolbarHeight,
        title: const Text('Theme Preview'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'Shared app themes',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Text(
            'Use this story to verify typography, color surfaces, and button styling before wiring components into the production app.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          _ThemePreviewCard(title: 'Light Theme', theme: lightTheme),
          const SizedBox(height: 16),
          _ThemePreviewCard(title: 'Dark Theme', theme: darkTheme),
        ],
      ),
    );
  }
}

class _ThemePreviewCard extends StatelessWidget {
  const _ThemePreviewCard({required this.title, required this.theme});

  final String title;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: theme,
      child: Builder(
        builder: (context) {
          final colorScheme = Theme.of(context).colorScheme;

          return Card(
            clipBehavior: Clip.antiAlias,
            child: Container(
              color: colorScheme.surface,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(
                    'Font family: ${AppTypography.fontFamily}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          color: colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          color: colorScheme.tertiaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  AppPrimaryButton(label: 'Primary action', onPressed: () {}),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
