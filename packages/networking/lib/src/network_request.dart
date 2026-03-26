import 'network_cancel_token.dart';
import 'network_request_body.dart';

enum NetworkMethod { get, post, put, patch, delete }

class NetworkRequest {
  const NetworkRequest({
    required this.method,
    required this.path,
    this.baseUrl,
    this.headers = const {},
    this.queryParameters = const {},
    this.body,
    this.cancelToken,
  });

  factory NetworkRequest.get({
    required String path,
    String? baseUrl,
    Map<String, String> headers = const {},
    Map<String, dynamic> queryParameters = const {},
    NetworkRequestBody? body,
    NetworkCancelToken? cancelToken,
  }) {
    return NetworkRequest(
      method: NetworkMethod.get,
      path: path,
      baseUrl: baseUrl,
      headers: headers,
      queryParameters: queryParameters,
      body: body,
      cancelToken: cancelToken,
    );
  }

  factory NetworkRequest.post({
    required String path,
    String? baseUrl,
    Map<String, String> headers = const {},
    Map<String, dynamic> queryParameters = const {},
    NetworkRequestBody? body,
    NetworkCancelToken? cancelToken,
  }) {
    return NetworkRequest(
      method: NetworkMethod.post,
      path: path,
      baseUrl: baseUrl,
      headers: headers,
      queryParameters: queryParameters,
      body: body,
      cancelToken: cancelToken,
    );
  }

  factory NetworkRequest.put({
    required String path,
    String? baseUrl,
    Map<String, String> headers = const {},
    Map<String, dynamic> queryParameters = const {},
    NetworkRequestBody? body,
    NetworkCancelToken? cancelToken,
  }) {
    return NetworkRequest(
      method: NetworkMethod.put,
      path: path,
      baseUrl: baseUrl,
      headers: headers,
      queryParameters: queryParameters,
      body: body,
      cancelToken: cancelToken,
    );
  }

  factory NetworkRequest.patch({
    required String path,
    String? baseUrl,
    Map<String, String> headers = const {},
    Map<String, dynamic> queryParameters = const {},
    NetworkRequestBody? body,
    NetworkCancelToken? cancelToken,
  }) {
    return NetworkRequest(
      method: NetworkMethod.patch,
      path: path,
      baseUrl: baseUrl,
      headers: headers,
      queryParameters: queryParameters,
      body: body,
      cancelToken: cancelToken,
    );
  }

  factory NetworkRequest.delete({
    required String path,
    String? baseUrl,
    Map<String, String> headers = const {},
    Map<String, dynamic> queryParameters = const {},
    NetworkRequestBody? body,
    NetworkCancelToken? cancelToken,
  }) {
    return NetworkRequest(
      method: NetworkMethod.delete,
      path: path,
      baseUrl: baseUrl,
      headers: headers,
      queryParameters: queryParameters,
      body: body,
      cancelToken: cancelToken,
    );
  }

  final NetworkMethod method;
  final String path;
  final String? baseUrl;
  final Map<String, String> headers;
  final Map<String, dynamic> queryParameters;
  final NetworkRequestBody? body;
  final NetworkCancelToken? cancelToken;
}
