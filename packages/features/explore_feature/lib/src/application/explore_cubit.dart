import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/explore_repository.dart';
import '../data/explore_repository_exception.dart';
import 'explore_failure.dart';
import 'explore_state.dart';

class ExploreCubit extends Cubit<ExploreState> {
  ExploreCubit({required ExploreRepository repository})
    : _repository = repository,
      super(const ExploreState());

  final ExploreRepository _repository;

  Future<void> loadHighlights() async {
    emit(state.copyWith(status: ExploreStatus.loading, clearFailure: true));

    try {
      final highlights = await _repository.fetchHighlights();
      emit(
        state.copyWith(
          status: ExploreStatus.ready,
          highlights: highlights,
          clearFailure: true,
        ),
      );
    } on ExploreRepositoryException catch (error) {
      if (error.failure.type == ExploreFailureType.cancelled) {
        emit(state.copyWith(status: ExploreStatus.ready, clearFailure: true));
        return;
      }

      emit(state.copyWith(status: ExploreStatus.ready, failure: error.failure));
    } catch (_) {
      emit(
        state.copyWith(
          status: ExploreStatus.ready,
          failure: const ExploreFailure.loadHighlights(),
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _repository.cancelPendingRequests();
    return super.close();
  }
}
