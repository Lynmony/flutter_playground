import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:networking/networking.dart';

import 'support/fake_http_client_adapter.dart';

class FakeAuthTokenProvider implements AuthTokenProvider {
  FakeAuthTokenProvider(this.token);

  final String? token;

  @override
  Future<String?> readAccessToken() async => token;

  @override
  Future<String?> refreshAccessToken() async => token;
}

void main() {
  test('send decodes a JSON response', () async {
    final client = DioNetworkClient(
      config: const NetworkClientConfig(),
      httpClientAdapter: FakeHttpClientAdapter(
        handler: (options, requestStream, cancelFuture) async {
          return ResponseBody.fromString(
            jsonEncode({'id': 1, 'title': 'Networking package'}),
            200,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          );
        },
      ),
    );

    final payload = await client.send<Map<String, dynamic>>(
      request: NetworkRequest.get(path: '/posts/1'),
      decoder: (data) => data as Map<String, dynamic>,
    );

    expect(payload['id'], 1);
    expect(payload['title'], 'Networking package');
  });

  test('send injects the auth header when a token is available', () async {
    late RequestOptions capturedOptions;

    final client = DioNetworkClient(
      config: const NetworkClientConfig(),
      tokenProvider: FakeAuthTokenProvider('token-123'),
      httpClientAdapter: FakeHttpClientAdapter(
        handler: (options, requestStream, cancelFuture) async {
          capturedOptions = options;
          return ResponseBody.fromString(
            jsonEncode({'ok': true}),
            200,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          );
        },
      ),
    );

    await client.send<bool>(
      request: NetworkRequest.get(path: '/me'),
      decoder: (data) => (data as Map<String, dynamic>)['ok'] as bool,
    );

    expect(capturedOptions.headers['Authorization'], 'Bearer token-123');
  });

  test('send maps server responses to a NetworkException', () async {
    final client = DioNetworkClient(
      config: const NetworkClientConfig(),
      httpClientAdapter: FakeHttpClientAdapter(
        handler: (options, requestStream, cancelFuture) async {
          return ResponseBody.fromString(
            jsonEncode({'message': 'Document not found'}),
            404,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          );
        },
      ),
    );

    await expectLater(
      client.send<void>(
        request: NetworkRequest.get(path: '/missing'),
        decoder: (_) {},
      ),
      throwsA(
        isA<NetworkException>().having(
          (error) => error.failure,
          'failure',
          const NetworkFailure(
            type: NetworkFailureType.notFound,
            message: 'Document not found',
            statusCode: 404,
          ),
        ),
      ),
    );
  });

  test('send supports cancelling an in-flight request', () async {
    final cancelToken = NetworkCancelToken();

    final client = DioNetworkClient(
      config: const NetworkClientConfig(),
      httpClientAdapter: FakeHttpClientAdapter(
        handler: (options, requestStream, cancelFuture) async {
          if (cancelFuture != null) {
            await cancelFuture;
          }

          throw DioException(
            requestOptions: options,
            type: DioExceptionType.cancel,
          );
        },
      ),
    );

    final future = client.send<void>(
      request: NetworkRequest.get(path: '/slow', cancelToken: cancelToken),
      decoder: (_) {},
    );

    cancelToken.cancel('Left screen');

    await expectLater(
      future,
      throwsA(
        isA<NetworkException>().having(
          (error) => error.failure.type,
          'failure.type',
          NetworkFailureType.cancelled,
        ),
      ),
    );
  });

  test('send builds multipart requests with fields and files', () async {
    late FormData capturedFormData;

    final client = DioNetworkClient(
      config: const NetworkClientConfig(),
      httpClientAdapter: FakeHttpClientAdapter(
        handler: (options, requestStream, cancelFuture) async {
          capturedFormData = options.data! as FormData;
          return ResponseBody.fromString(
            jsonEncode({'ok': true}),
            201,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          );
        },
      ),
    );

    await client.send<bool>(
      request: NetworkRequest.post(
        path: '/uploads',
        body: const MultipartRequestBody(
          fields: [
            MultipartField('title', 'Sunset spot'),
            MultipartField('description', 'Good river view'),
            MultipartField('userId', 42),
          ],
          files: [
            MultipartFileData.fromBytes(
              fieldName: 'image',
              bytes: [1, 2, 3, 4],
              fileName: 'sunset.jpg',
              contentType: 'image/jpeg',
            ),
          ],
        ),
      ),
      decoder: (data) => (data as Map<String, dynamic>)['ok'] as bool,
    );

    expect(
      capturedFormData.fields
          .map((entry) => '${entry.key}:${entry.value}')
          .toList(growable: false),
      const ['title:Sunset spot', 'description:Good river view', 'userId:42'],
    );
    expect(capturedFormData.files, hasLength(1));
    expect(capturedFormData.files.single.key, 'image');
    expect(capturedFormData.files.single.value.filename, 'sunset.jpg');
  });
}
