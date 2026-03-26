import 'package:dio/dio.dart';

import '../../network_client_config.dart';

class NetworkLogInterceptor extends Interceptor {
  NetworkLogInterceptor({NetworkLogWriter? logWriter})
    : _logWriter = logWriter ?? _defaultLogWriter;

  static const _requestStartedAtKey = 'request_started_at';

  final NetworkLogWriter _logWriter;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_requestStartedAtKey] = DateTime.now();

    _logWriter('[API] --> ${options.method.toUpperCase()} ${options.uri}');

    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final duration = _readDuration(response.requestOptions);

    _logWriter(
      '[API] <-- ${response.statusCode} ${response.requestOptions.method.toUpperCase()} ${response.requestOptions.uri} (${duration.inMilliseconds} ms)',
    );

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final duration = _readDuration(err.requestOptions);

    _logWriter(
      '[API] xx> ${err.response?.statusCode ?? err.type.name} ${err.requestOptions.method.toUpperCase()} ${err.requestOptions.uri} (${duration.inMilliseconds} ms)',
    );

    handler.next(err);
  }

  Duration _readDuration(RequestOptions requestOptions) {
    final startedAt = requestOptions.extra[_requestStartedAtKey];

    if (startedAt is DateTime) {
      return DateTime.now().difference(startedAt);
    }

    return Duration.zero;
  }

  static void _defaultLogWriter(String message) {
    // ignore: avoid_print
    print(message);
  }
}
