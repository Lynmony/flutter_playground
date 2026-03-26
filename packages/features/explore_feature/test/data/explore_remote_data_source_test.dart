import 'dart:convert';
import 'dart:io';

import 'package:explore_feature/src/data/explore_api_config.dart';
import 'package:explore_feature/src/data/explore_remote_data_source.dart';
import 'package:explore_feature/src/data/explore_suggestion_upload_request.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:networking/networking.dart';

import '../support/recording_network_client.dart';

void main() {
  late RecordingNetworkClient networkClient;
  late ExploreApiConfig apiConfig;
  late ExploreRemoteDataSource dataSource;

  setUp(() {
    networkClient = RecordingNetworkClient();
    apiConfig = const ExploreApiConfig(
      baseUrl: 'https://example.com',
      defaultHeaders: {'X-Feature-Key': 'explore'},
    );
    dataSource = ExploreRemoteDataSource(
      networkClient: networkClient,
      apiConfig: apiConfig,
    );
  });

  test(
    'fetchHighlights uses the feature config and parses the response',
    () async {
      networkClient.nextData = jsonDecode(
        File('test/fixtures/explore_posts.json').readAsStringSync(),
      );

      final highlights = await dataSource.fetchHighlights();
      final request = networkClient.lastRequest!;

      expect(request.method, NetworkMethod.get);
      expect(request.baseUrl, apiConfig.baseUrl);
      expect(request.path, apiConfig.highlightsPath);
      expect(request.headers, apiConfig.defaultHeaders);
      expect(request.queryParameters, const {'_limit': 8});
      expect(highlights, hasLength(2));
      expect(
        highlights.first.toModel().title,
        'Dio setup for modular Flutter apps',
      );
    },
  );

  test(
    'uploadSuggestion builds a multipart request with fields and an image',
    () async {
      networkClient.nextData = {
        'id': 99,
        'userId': 7,
        'title': 'Hidden cafe',
        'body': 'Has parking and strong coffee.',
      };

      final receipt = await dataSource.uploadSuggestion(
        request: const ExploreSuggestionUploadRequest(
          userId: 7,
          title: 'Hidden cafe',
          description: 'Has parking and strong coffee.',
          attachment: ExploreSuggestionAttachment(
            fileName: 'cafe.jpg',
            bytes: [1, 2, 3, 4],
            contentType: 'image/jpeg',
          ),
        ),
      );

      final sentRequest = networkClient.lastRequest!;
      final requestBody = sentRequest.body! as MultipartRequestBody;

      expect(sentRequest.method, NetworkMethod.post);
      expect(sentRequest.baseUrl, apiConfig.baseUrl);
      expect(sentRequest.path, apiConfig.suggestionUploadPath);
      expect(sentRequest.headers, apiConfig.defaultHeaders);
      expect(
        requestBody.fields
            .map((field) => '${field.name}:${field.value}')
            .toList(growable: false),
        const [
          'title:Hidden cafe',
          'description:Has parking and strong coffee.',
          'userId:7',
        ],
      );
      expect(requestBody.files, hasLength(1));
      expect(requestBody.files.single.fieldName, 'image');
      expect(requestBody.files.single.fileName, 'cafe.jpg');
      expect(requestBody.files.single.contentType, 'image/jpeg');
      expect(receipt.toModel().id, 99);
    },
  );
}
