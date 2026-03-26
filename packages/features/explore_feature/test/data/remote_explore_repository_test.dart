import 'dart:convert';
import 'dart:io';

import 'package:explore_feature/src/application/explore_failure.dart';
import 'package:explore_feature/src/data/explore_api_config.dart';
import 'package:explore_feature/src/data/explore_remote_data_source.dart';
import 'package:explore_feature/src/data/explore_repository_exception.dart';
import 'package:explore_feature/src/data/explore_suggestion_upload_request.dart';
import 'package:explore_feature/src/data/remote_explore_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:networking/networking.dart';

import '../support/recording_network_client.dart';

void main() {
  late RecordingNetworkClient networkClient;
  late RemoteExploreRepository repository;

  setUp(() {
    networkClient = RecordingNetworkClient();

    repository = RemoteExploreRepository(
      remoteDataSource: ExploreRemoteDataSource(
        networkClient: networkClient,
        apiConfig: const ExploreApiConfig(baseUrl: 'https://example.com'),
      ),
    );
  });

  test('fetchHighlights maps remote DTOs into feature models', () async {
    networkClient.nextData = jsonDecode(
      File('test/fixtures/explore_posts.json').readAsStringSync(),
    );

    final highlights = await repository.fetchHighlights();

    expect(highlights, hasLength(2));
    expect(highlights.first.id, 1);
    expect(highlights.first.title, 'Dio setup for modular Flutter apps');
  });

  test(
    'fetchHighlights exposes a feature failure instead of NetworkException',
    () async {
      networkClient.nextError = const NetworkException(
        NetworkFailure(
          type: NetworkFailureType.notFound,
          message: 'Highlights endpoint is missing',
          statusCode: 404,
        ),
      );

      await expectLater(
        repository.fetchHighlights(),
        throwsA(
          isA<ExploreRepositoryException>().having(
            (error) => error.failure,
            'failure',
            const ExploreFailure.loadHighlights(
              details: 'Highlights endpoint is missing',
            ),
          ),
        ),
      );
    },
  );

  test(
    'uploadSuggestion maps transport failures into feature failures',
    () async {
      networkClient.nextError = const NetworkException(
        NetworkFailure(
          type: NetworkFailureType.validation,
          message: 'Image is required',
          statusCode: 422,
        ),
      );

      await expectLater(
        repository.uploadSuggestion(
          const ExploreSuggestionUploadRequest(
            userId: 3,
            title: 'Night market',
            description: 'Best after 7pm',
            attachment: ExploreSuggestionAttachment(
              fileName: 'market.jpg',
              bytes: [9, 8, 7],
              contentType: 'image/jpeg',
            ),
          ),
        ),
        throwsA(
          isA<ExploreRepositoryException>().having(
            (error) => error.failure,
            'failure',
            const ExploreFailure.uploadSuggestion(details: 'Image is required'),
          ),
        ),
      );
    },
  );
}
