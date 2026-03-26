import '../application/explore_failure.dart';

class ExploreRepositoryException implements Exception {
  const ExploreRepositoryException(this.failure);

  final ExploreFailure failure;

  @override
  String toString() {
    return 'ExploreRepositoryException(failure: ${failure.type}, details: ${failure.details})';
  }
}
