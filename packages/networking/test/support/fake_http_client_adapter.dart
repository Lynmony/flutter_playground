import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';

typedef AdapterHandler =
    Future<ResponseBody> Function(
      RequestOptions options,
      Stream<Uint8List>? requestStream,
      Future<void>? cancelFuture,
    );

class FakeHttpClientAdapter implements HttpClientAdapter {
  FakeHttpClientAdapter({required AdapterHandler handler}) : _handler = handler;

  final AdapterHandler _handler;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    return _handler(options, requestStream, cancelFuture);
  }

  @override
  void close({bool force = false}) {}
}
