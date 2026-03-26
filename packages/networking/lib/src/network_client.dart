import 'network_request.dart';

typedef NetworkDecoder<T> = T Function(Object? data);

abstract interface class NetworkClient {
  Future<T> send<T>({
    required NetworkRequest request,
    required NetworkDecoder<T> decoder,
  });
}
