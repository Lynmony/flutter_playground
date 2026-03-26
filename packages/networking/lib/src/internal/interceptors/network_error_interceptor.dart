import 'package:dio/dio.dart';

import '../../network_exception.dart';
import '../dio_error_mapper.dart';

class NetworkErrorInterceptor extends Interceptor {
  NetworkErrorInterceptor({required DioErrorMapper errorMapper})
    : _errorMapper = errorMapper;

  final DioErrorMapper _errorMapper;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final normalizedError = DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      type: err.type,
      error: NetworkException(_errorMapper.map(err)),
      stackTrace: err.stackTrace,
      message: err.message,
    );

    handler.next(normalizedError);
  }
}
