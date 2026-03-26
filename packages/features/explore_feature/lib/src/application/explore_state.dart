import 'package:equatable/equatable.dart';

import '../data/explore_highlight.dart';
import 'explore_failure.dart';

enum ExploreStatus { initial, loading, ready }

class ExploreState extends Equatable {
  const ExploreState({
    this.status = ExploreStatus.initial,
    this.highlights = const [],
    this.failure,
  });

  final ExploreStatus status;
  final List<ExploreHighlight> highlights;
  final ExploreFailure? failure;

  bool get isInitialLoading =>
      status == ExploreStatus.loading && highlights.isEmpty;

  ExploreState copyWith({
    ExploreStatus? status,
    List<ExploreHighlight>? highlights,
    ExploreFailure? failure,
    bool clearFailure = false,
  }) {
    return ExploreState(
      status: status ?? this.status,
      highlights: highlights ?? this.highlights,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  List<Object?> get props => [status, highlights, failure];
}
