import 'package:bloc_test/bloc_test.dart';
import 'package:explore_feature/explore_feature.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockExploreRepository extends Mock implements ExploreRepository {}

void main() {
  late MockExploreRepository repository;

  setUp(() {
    repository = MockExploreRepository();
    when(() => repository.cancelPendingRequests()).thenAnswer((_) {});
  });

  blocTest<ExploreCubit, ExploreState>(
    'loadHighlights emits ready state with remote highlights',
    setUp: () {
      when(() => repository.fetchHighlights()).thenAnswer(
        (_) async => const [
          ExploreHighlight(
            id: 1,
            title: 'Remote item',
            summary: 'Loaded from the repository.',
          ),
        ],
      );
    },
    build: () => ExploreCubit(repository: repository),
    act: (cubit) => cubit.loadHighlights(),
    expect: () => const [
      ExploreState(status: ExploreStatus.loading),
      ExploreState(
        status: ExploreStatus.ready,
        highlights: [
          ExploreHighlight(
            id: 1,
            title: 'Remote item',
            summary: 'Loaded from the repository.',
          ),
        ],
      ),
    ],
  );

  blocTest<ExploreCubit, ExploreState>(
    'loadHighlights emits a feature failure when the repository throws',
    setUp: () {
      when(() => repository.fetchHighlights()).thenThrow(
        const ExploreRepositoryException(
          ExploreFailure.loadHighlights(details: 'Request failed'),
        ),
      );
    },
    build: () => ExploreCubit(repository: repository),
    act: (cubit) => cubit.loadHighlights(),
    expect: () => const [
      ExploreState(status: ExploreStatus.loading),
      ExploreState(
        status: ExploreStatus.ready,
        failure: ExploreFailure.loadHighlights(details: 'Request failed'),
      ),
    ],
  );
}
