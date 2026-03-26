import 'package:equatable/equatable.dart';

enum ExploreFailureType { loadHighlights, uploadSuggestion, cancelled }

class ExploreFailure extends Equatable {
  const ExploreFailure.loadHighlights({this.details})
    : type = ExploreFailureType.loadHighlights;

  const ExploreFailure.uploadSuggestion({this.details})
    : type = ExploreFailureType.uploadSuggestion;

  const ExploreFailure.cancelled({this.details})
    : type = ExploreFailureType.cancelled;

  final ExploreFailureType type;
  final String? details;

  @override
  List<Object?> get props => [type, details];
}
