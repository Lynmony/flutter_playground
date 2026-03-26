import 'package:networking/networking.dart';

import '../application/explore_failure.dart';
import 'explore_highlight.dart';
import 'explore_remote_data_source.dart';
import 'explore_repository.dart';
import 'explore_repository_exception.dart';
import 'explore_suggestion_receipt.dart';
import 'explore_suggestion_upload_request.dart';

class RemoteExploreRepository implements ExploreRepository {
  RemoteExploreRepository({required ExploreRemoteDataSource remoteDataSource})
    : _remoteDataSource = remoteDataSource;

  final ExploreRemoteDataSource _remoteDataSource;

  NetworkCancelToken? _activeRequest;

  @override
  Future<List<ExploreHighlight>> fetchHighlights() async {
    _replaceActiveRequest();
    final cancelToken = _activeRequest!;

    try {
      final highlights = await _remoteDataSource.fetchHighlights(
        cancelToken: cancelToken,
      );

      return highlights
          .map((highlight) => highlight.toModel())
          .toList(growable: false);
    } on NetworkException catch (error, stackTrace) {
      _throwMappedFailure(
        error: error,
        stackTrace: stackTrace,
        failureFactory: ExploreFailure.loadHighlights,
      );
    } catch (_, stackTrace) {
      Error.throwWithStackTrace(
        const ExploreRepositoryException(ExploreFailure.loadHighlights()),
        stackTrace,
      );
    } finally {
      _clearActiveRequest(cancelToken);
    }
  }

  @override
  Future<ExploreSuggestionReceipt> uploadSuggestion(
    ExploreSuggestionUploadRequest request,
  ) async {
    _replaceActiveRequest();
    final cancelToken = _activeRequest!;

    try {
      final receipt = await _remoteDataSource.uploadSuggestion(
        request: request,
        cancelToken: cancelToken,
      );

      return receipt.toModel();
    } on NetworkException catch (error, stackTrace) {
      _throwMappedFailure(
        error: error,
        stackTrace: stackTrace,
        failureFactory: ExploreFailure.uploadSuggestion,
      );
    } catch (_, stackTrace) {
      Error.throwWithStackTrace(
        const ExploreRepositoryException(ExploreFailure.uploadSuggestion()),
        stackTrace,
      );
    } finally {
      _clearActiveRequest(cancelToken);
    }
  }

  @override
  void cancelPendingRequests() {
    _activeRequest?.cancel('Cancelled by consumer.');
    _activeRequest = null;
  }

  void _replaceActiveRequest() {
    _activeRequest?.cancel('Replaced by a new explore request.');
    _activeRequest = NetworkCancelToken();
  }

  void _clearActiveRequest(NetworkCancelToken cancelToken) {
    if (identical(_activeRequest, cancelToken)) {
      _activeRequest = null;
    }
  }

  Never _throwMappedFailure({
    required NetworkException error,
    required StackTrace stackTrace,
    required ExploreFailure Function({String? details}) failureFactory,
  }) {
    if (error.failure.isCancelled) {
      Error.throwWithStackTrace(
        const ExploreRepositoryException(ExploreFailure.cancelled()),
        stackTrace,
      );
    }

    Error.throwWithStackTrace(
      ExploreRepositoryException(
        failureFactory(details: error.failure.message),
      ),
      stackTrace,
    );
  }
}
