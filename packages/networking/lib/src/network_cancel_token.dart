import 'package:dio/dio.dart';

class NetworkCancelToken {
  NetworkCancelToken() : _dioToken = CancelToken();

  final CancelToken _dioToken;

  bool get isCancelled => _dioToken.isCancelled;

  CancelToken asDioCancelToken() => _dioToken;

  void cancel([String? reason]) {
    _dioToken.cancel(reason);
  }
}
