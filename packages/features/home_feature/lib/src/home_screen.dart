import 'package:flutter/material.dart';
import 'package:component_library/component_library.dart';

import 'l10n/home_l10n.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.onOpenDetailsTap, super.key});

  final VoidCallback onOpenDetailsTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.homeL10n;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          bottom: TabBar.secondary(
            tabs: [
              Tab(text: l10n.homeOverviewTabLabel),
              Tab(text: l10n.homeExamplesTabLabel),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _OverviewTab(onOpenDetailsTap: onOpenDetailsTap),
            const _ExamplesTab(),
          ],
        ),
      ),
    );
  }
}

class _OverviewTab extends StatelessWidget {
  const _OverviewTab({required this.onOpenDetailsTap});

  final VoidCallback onOpenDetailsTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.homeL10n;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          l10n.signedInUserGreeting(l10n.sampleUserName),
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 12),
        Text(l10n.homeOverviewDescription),
        const SizedBox(height: 24),
        AppPrimaryButton(
          label: l10n.openSampleDetailsButtonLabel,
          onPressed: onOpenDetailsTap,
        ),
      ],
    );
  }
}

class _ExamplesTab extends StatelessWidget {
  const _ExamplesTab();

  @override
  Widget build(BuildContext context) {
    final l10n = context.homeL10n;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(l10n.homeExamplesDescription),
          ),
        ),
      ],
    );
  }
}
