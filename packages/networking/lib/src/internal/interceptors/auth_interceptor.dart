import 'package:dio/dio.dart';

import '../../auth_token_provider.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor({required AuthTokenProvider tokenProvider})
    : _tokenProvider = tokenProvider;

  final AuthTokenProvider _tokenProvider;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokenProvider.readAccessToken();

    if (token != null &&
        token.isNotEmpty &&
        options.headers.containsKey('Authorization') == false) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }
}
