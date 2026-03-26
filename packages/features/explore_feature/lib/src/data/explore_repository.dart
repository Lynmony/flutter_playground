import 'explore_highlight.dart';
import 'explore_suggestion_receipt.dart';
import 'explore_suggestion_upload_request.dart';

abstract interface class ExploreRepository {
  Future<List<ExploreHighlight>> fetchHighlights();

  Future<ExploreSuggestionReceipt> uploadSuggestion(
    ExploreSuggestionUploadRequest request,
  );

  void cancelPendingRequests();
}
