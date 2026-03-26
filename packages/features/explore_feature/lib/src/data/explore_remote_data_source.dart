import 'package:networking/networking.dart';

import 'explore_api_config.dart';
import 'explore_highlight_dto.dart';
import 'explore_suggestion_receipt_dto.dart';
import 'explore_suggestion_upload_request.dart';

class ExploreRemoteDataSource {
  ExploreRemoteDataSource({
    required NetworkClient networkClient,
    required ExploreApiConfig apiConfig,
  }) : _networkClient = networkClient,
       _apiConfig = apiConfig;

  final NetworkClient _networkClient;
  final ExploreApiConfig _apiConfig;

  Future<List<ExploreHighlightDto>> fetchHighlights({
    NetworkCancelToken? cancelToken,
  }) {
    return _networkClient.send<List<ExploreHighlightDto>>(
      request: NetworkRequest.get(
        baseUrl: _apiConfig.baseUrl,
        path: _apiConfig.highlightsPath,
        headers: _apiConfig.defaultHeaders,
        queryParameters: const {'_limit': 8},
        cancelToken: cancelToken,
      ),
      decoder: (data) {
        final rawList = data is List ? data : <Object?>[];

        return rawList
            .map((item) => ExploreHighlightDto.fromJson(_asJsonMap(item)))
            .toList(growable: false);
      },
    );
  }

  Future<ExploreSuggestionReceiptDto> uploadSuggestion({
    required ExploreSuggestionUploadRequest request,
    NetworkCancelToken? cancelToken,
  }) {
    return _networkClient.send<ExploreSuggestionReceiptDto>(
      request: NetworkRequest.post(
        baseUrl: _apiConfig.baseUrl,
        path: _apiConfig.suggestionUploadPath,
        headers: _apiConfig.defaultHeaders,
        body: MultipartRequestBody(
          fields: [
            MultipartField('title', request.title),
            MultipartField('description', request.description),
            MultipartField('userId', request.userId),
          ],
          files: [request.attachment.toMultipartFileData(fieldName: 'image')],
        ),
        cancelToken: cancelToken,
      ),
      decoder: (data) {
        return ExploreSuggestionReceiptDto.fromJson(_asJsonMap(data));
      },
    );
  }

  Map<String, dynamic> _asJsonMap(Object? value) {
    if (value is Map<String, dynamic>) {
      return value;
    }

    if (value is Map) {
      return value.map((key, item) => MapEntry(key.toString(), item));
    }

    throw const FormatException('Expected a JSON object.');
  }
}
