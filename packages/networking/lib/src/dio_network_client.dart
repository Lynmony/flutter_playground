import 'package:dio/dio.dart';

import 'auth_token_provider.dart';
import 'network_client.dart';
import 'network_client_config.dart';
import 'network_exception.dart';
import 'network_failure.dart';
import 'network_request.dart';
import 'network_request_body.dart';
import 'internal/dio_error_mapper.dart';
import 'internal/interceptors/auth_interceptor.dart';
import 'internal/interceptors/network_error_interceptor.dart';
import 'internal/interceptors/network_log_interceptor.dart';

class DioNetworkClient implements NetworkClient {
  DioNetworkClient({
    required NetworkClientConfig config,
    AuthTokenProvider? tokenProvider,
    HttpClientAdapter? httpClientAdapter,
  }) : _config = config,
       _errorMapper = const DioErrorMapper(),
       _dio = Dio(
         BaseOptions(
           baseUrl: config.baseUrl ?? '',
           headers: config.defaultHeaders,
           connectTimeout: config.connectTimeout,
           receiveTimeout: config.receiveTimeout,
           sendTimeout: config.sendTimeout,
           responseType: ResponseType.json,
         ),
       ) {
    if (httpClientAdapter != null) {
      _dio.httpClientAdapter = httpClientAdapter;
    }

    _dio.interceptors.addAll([
      AuthInterceptor(tokenProvider: tokenProvider ?? NoopAuthTokenProvider()),
      NetworkErrorInterceptor(errorMapper: _errorMapper),
      if (_config.enableLogs)
        NetworkLogInterceptor(logWriter: _config.logWriter),
    ]);
  }

  final NetworkClientConfig _config;
  final DioErrorMapper _errorMapper;
  final Dio _dio;

  @override
  Future<T> send<T>({
    required NetworkRequest request,
    required NetworkDecoder<T> decoder,
  }) async {
    try {
      final requestBody = await _buildRequestBody(request.body);
      final response = await _dio.request<dynamic>(
        _resolvePath(request),
        data: requestBody,
        queryParameters: request.queryParameters.isEmpty
            ? null
            : request.queryParameters,
        options: Options(
          method: request.method.name.toUpperCase(),
          headers: request.headers.isEmpty ? null : request.headers,
          contentType: _resolveContentType(request.body),
        ),
        cancelToken: request.cancelToken?.asDioCancelToken(),
      );

      return decoder(response.data);
    } catch (error, stackTrace) {
      final failure = _mapFailure(error);
      Error.throwWithStackTrace(NetworkException(failure), stackTrace);
    }
  }

  NetworkFailure _mapFailure(Object error) {
    if (error is DioException && error.error is NetworkException) {
      return (error.error! as NetworkException).failure;
    }

    return _errorMapper.map(error);
  }

  String _resolvePath(NetworkRequest request) {
    final requestBaseUrl = request.baseUrl;

    if (requestBaseUrl == null || requestBaseUrl.isEmpty) {
      return request.path;
    }

    return Uri.parse(requestBaseUrl).resolve(request.path).toString();
  }

  Future<Object?> _buildRequestBody(NetworkRequestBody? body) async {
    if (body == null) {
      return null;
    }

    if (body is JsonRequestBody) {
      return body.value;
    }

    if (body is MultipartRequestBody) {
      final formData = FormData();

      for (final field in body.fields) {
        final value = field.value;
        if (value != null) {
          formData.fields.add(MapEntry(field.name, value.toString()));
        }
      }

      for (final file in body.files) {
        formData.files.add(
          MapEntry(file.fieldName, await _buildMultipartFile(file)),
        );
      }

      return formData;
    }

    return null;
  }

  String? _resolveContentType(NetworkRequestBody? body) {
    if (body is JsonRequestBody) {
      return Headers.jsonContentType;
    }

    if (body is MultipartRequestBody) {
      return Headers.multipartFormDataContentType;
    }

    return null;
  }

  Future<MultipartFile> _buildMultipartFile(MultipartFileData file) async {
    final contentType = file.contentType == null
        ? null
        : DioMediaType.parse(file.contentType!);

    if (file.bytes != null) {
      return MultipartFile.fromBytes(
        file.bytes!,
        filename: file.fileName,
        contentType: contentType,
      );
    }

    final filePath = file.filePath;
    if (filePath == null || filePath.isEmpty) {
      throw const FormatException('Multipart file data is missing a source.');
    }

    return MultipartFile.fromFile(
      filePath,
      filename: file.fileName ?? _inferFileName(filePath),
      contentType: contentType,
    );
  }

  String _inferFileName(String filePath) {
    final uri = Uri.file(filePath);

    if (uri.pathSegments.isNotEmpty) {
      return uri.pathSegments.last;
    }

    return 'upload.bin';
  }
}
