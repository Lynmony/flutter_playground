abstract class AuthTokenProvider {
  Future<String?> readAccessToken();

  Future<String?> refreshAccessToken() async => null;
}

class NoopAuthTokenProvider implements AuthTokenProvider {
  @override
  Future<String?> readAccessToken() async => null;

  @override
  Future<String?> refreshAccessToken() async => null;
}
