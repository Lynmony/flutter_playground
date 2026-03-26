import 'package:dio/dio.dart';

import '../network_exception.dart';
import '../network_failure.dart';

class DioErrorMapper {
  const DioErrorMapper();

  NetworkFailure map(Object error) {
    if (error is NetworkException) {
      return error.failure;
    }

    if (error is DioException) {
      return _mapDioException(error);
    }

    if (error is FormatException || error is TypeError) {
      return const NetworkFailure(
        type: NetworkFailureType.serialization,
        message: 'The server response could not be read.',
      );
    }

    return const NetworkFailure(
      type: NetworkFailureType.unknown,
      message: 'Something went wrong. Please try again.',
    );
  }

  NetworkFailure _mapDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.cancel:
        return const NetworkFailure(
          type: NetworkFailureType.cancelled,
          message: 'The request was cancelled.',
        );
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkFailure(
          type: NetworkFailureType.timeout,
          message: 'The request timed out. Please try again.',
        );
      case DioExceptionType.connectionError:
        return const NetworkFailure(
          type: NetworkFailureType.network,
          message: 'No internet connection. Check your network and try again.',
        );
      case DioExceptionType.badCertificate:
        return const NetworkFailure(
          type: NetworkFailureType.network,
          message: 'A secure connection could not be established.',
        );
      case DioExceptionType.badResponse:
        return _mapStatusCode(
          statusCode: error.response?.statusCode,
          responseData: error.response?.data,
        );
      case DioExceptionType.unknown:
        return const NetworkFailure(
          type: NetworkFailureType.unknown,
          message: 'Something went wrong. Please try again.',
        );
    }
  }

  NetworkFailure _mapStatusCode({
    required int? statusCode,
    required Object? responseData,
  }) {
    final serverMessage = _readServerMessage(responseData);

    if (statusCode == 401) {
      return NetworkFailure(
        type: NetworkFailureType.unauthorized,
        message:
            serverMessage ?? 'Your session has expired. Please sign in again.',
        statusCode: statusCode,
      );
    }

    if (statusCode == 403) {
      return NetworkFailure(
        type: NetworkFailureType.forbidden,
        message: serverMessage ?? 'You do not have access to this resource.',
        statusCode: statusCode,
      );
    }

    if (statusCode == 404) {
      return NetworkFailure(
        type: NetworkFailureType.notFound,
        message: serverMessage ?? 'The requested resource was not found.',
        statusCode: statusCode,
      );
    }

    if (statusCode == 409) {
      return NetworkFailure(
        type: NetworkFailureType.conflict,
        message: serverMessage ?? 'The request could not be completed.',
        statusCode: statusCode,
      );
    }

    if (statusCode == 422) {
      return NetworkFailure(
        type: NetworkFailureType.validation,
        message: serverMessage ?? 'Some fields are invalid.',
        statusCode: statusCode,
      );
    }

    if (statusCode != null && statusCode >= 500) {
      return NetworkFailure(
        type: NetworkFailureType.server,
        message: serverMessage ?? 'The server is unavailable right now.',
        statusCode: statusCode,
      );
    }

    return NetworkFailure(
      type: NetworkFailureType.unknown,
      message: serverMessage ?? 'Something went wrong. Please try again.',
      statusCode: statusCode,
    );
  }

  String? _readServerMessage(Object? responseData) {
    if (responseData is Map<String, dynamic>) {
      final message = responseData['message'] ?? responseData['error'];
      if (message is String && message.trim().isNotEmpty) {
        return message;
      }
    }

    if (responseData is String && responseData.trim().isNotEmpty) {
      return responseData;
    }

    return null;
  }
}
