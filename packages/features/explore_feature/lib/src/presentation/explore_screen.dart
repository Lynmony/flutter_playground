import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../application/explore_cubit.dart';
import '../application/explore_failure.dart';
import '../application/explore_state.dart';
import '../l10n/explore_l10n.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ExploreCubit, ExploreState>(
      listenWhen: (previous, current) {
        return previous.failure != current.failure &&
            current.failure != null &&
            current.highlights.isNotEmpty;
      },
      listener: (context, state) {
        final failure = state.failure;
        if (failure == null) {
          return;
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_localizedFailureMessage(context, failure))),
        );
      },
      builder: (context, state) {
        final l10n = context.exploreL10n;

        if (state.isInitialLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return Scaffold(
          appBar: AppBar(),
          body: RefreshIndicator(
            onRefresh: () => context.read<ExploreCubit>().loadHighlights(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(24),
              children: [
                Text(
                  l10n.remoteHighlightsTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.exploreDescription,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                if (state.failure != null && state.highlights.isEmpty) ...[
                  _FailureCard(
                    message: _localizedFailureMessage(context, state.failure!),
                    onRetry: () =>
                        context.read<ExploreCubit>().loadHighlights(),
                  ),
                ] else ...[
                  for (final highlight in state.highlights) ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              highlight.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              highlight.summary,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (state.highlights.isEmpty)
                    _FailureCard(
                      message: l10n.noHighlightsAvailableMessage,
                      onRetry: () =>
                          context.read<ExploreCubit>().loadHighlights(),
                      showRetry: false,
                    ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FailureCard extends StatelessWidget {
  const _FailureCard({
    required this.message,
    required this.onRetry,
    this.showRetry = true,
  });

  final String message;
  final VoidCallback onRetry;
  final bool showRetry;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message, style: Theme.of(context).textTheme.bodyMedium),
            if (showRetry) ...[
              const SizedBox(height: 16),
              FilledButton(
                onPressed: onRetry,
                child: Text(context.exploreL10n.retryButtonLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

String _localizedFailureMessage(BuildContext context, ExploreFailure failure) {
  if (failure.details != null && failure.details!.isNotEmpty) {
    return failure.details!;
  }

  final l10n = context.exploreL10n;

  return switch (failure.type) {
    ExploreFailureType.loadHighlights => l10n.couldNotLoadHighlightsMessage,
    ExploreFailureType.uploadSuggestion => l10n.couldNotUploadSuggestionMessage,
    ExploreFailureType.cancelled => l10n.requestCancelledMessage,
  };
}
