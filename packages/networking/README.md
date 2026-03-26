# networking

`networking` is the shared transport package for this workspace. It owns the Dio client, common request defaults, auth injection hooks, error normalization, cancellation, and multipart request building. It does not know anything about feature endpoints, DTOs, repository logic, or environment values.

The intended usage is simple:

- the app creates one `NetworkClient`
- each feature package depends on `networking`
- each feature package defines its own base URL, paths, headers, DTOs, and repository implementation

That split keeps the transport layer reusable while letting feature packages stay fully vertical and independent.

## What belongs here

This package is responsible for:

- creating and configuring the Dio client
- normalizing transport errors into `NetworkFailure`
- exposing a small request API through `NetworkClient`
- injecting bearer tokens through `AuthTokenProvider`
- building multipart/form-data requests without leaking `FormData`
- supporting request cancellation

This package intentionally does not own:

- endpoint constants for a feature
- feature request or response DTOs
- repository implementations
- `dart-define` reads
- app-level dependency injection

## Client setup

The root app should create the client and register it in DI. A feature package should receive `NetworkClient` as a dependency, not build its own Dio instance.

```dart
final client = DioNetworkClient(
  config: const NetworkClientConfig(
    enableLogs: true,
  ),
  tokenProvider: NoopAuthTokenProvider(),
);
```

If an app wants a different base URL per feature, keep the client generic and pass the base URL through each feature's config object.

## JSON requests

Feature packages build requests with `NetworkRequest` and decode the payload inside their own data source.

```dart
final posts = await networkClient.send<List<PostDto>>(
  request: NetworkRequest.get(
    baseUrl: apiConfig.baseUrl,
    path: '/posts',
    headers: apiConfig.defaultHeaders,
    queryParameters: const {'_limit': 20},
  ),
  decoder: (data) {
    final rawList = data as List<dynamic>;
    return rawList
        .cast<Map<String, dynamic>>()
        .map(PostDto.fromJson)
        .toList(growable: false);
  },
);
```

The feature owns the DTO and the endpoint. `networking` only handles transport.

## Multipart requests

Multipart uploads use `MultipartRequestBody`, `MultipartField`, and `MultipartFileData`. Feature packages do not need `FormData` or `MultipartFile`.

This is the common case for an upload with an image and some normal fields:

```dart
await networkClient.send<void>(
  request: NetworkRequest.post(
    baseUrl: apiConfig.baseUrl,
    path: '/suggestions',
    body: MultipartRequestBody(
      fields: const [
        MultipartField('title', 'Sunset spot'),
        MultipartField('description', 'Good river view near the bridge'),
        MultipartField('userId', 42),
      ],
      files: [
        MultipartFileData.fromBytes(
          fieldName: 'image',
          bytes: imageBytes,
          fileName: 'sunset.jpg',
          contentType: 'image/jpeg',
        ),
      ],
    ),
  ),
  decoder: (_) {},
);
```

If the feature already has a file path instead of bytes, it can use `MultipartFileData.fromPath(...)` and keep the rest of the request the same.

Initial scope is standard multipart upload only. Resumable or background upload flows should be added only when a real feature needs them.

## Auth headers

`AuthTokenProvider` is the extension point for bearer token injection.

```dart
class SessionTokenProvider implements AuthTokenProvider {
  @override
  Future<String?> readAccessToken() async {
    return sessionStore.currentAccessToken;
  }
}
```

The request interceptor adds `Authorization: Bearer ...` automatically when a token is available. Refresh-token policy is intentionally not implemented here yet. The contract leaves room for it later without forcing that behavior into every app up front.

## Failure handling

`DioException` stays inside this package. Callers receive `NetworkException`, which contains a normalized `NetworkFailure`.

Typical usage in a repository looks like this:

```dart
try {
  final dto = await remoteDataSource.loadThing();
  return dto.toModel();
} on NetworkException catch (error) {
  throw FeatureRepositoryException(
    FeatureFailure.load(message: error.failure.message),
  );
}
```

That keeps transport details out of feature state and UI layers.

## Mocking in tests

Feature packages should usually mock `NetworkClient`, not Dio.

That keeps tests focused on the feature's request shaping, DTO parsing, and failure mapping. It also means feature packages do not need to know anything about Dio adapters or interceptors.

For tests inside this package, use a fake `HttpClientAdapter` to verify the actual Dio request behavior.

## A practical feature shape

The pattern we expect in a feature package looks like this:

- API config object that carries the feature's base URL and default headers
- remote data source that depends on `NetworkClient`
- DTOs that parse raw payloads
- repository implementation that maps `NetworkException` into feature failures

That structure scales cleanly because each feature keeps its API details local while still sharing a consistent transport layer.
