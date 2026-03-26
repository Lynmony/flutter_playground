import 'package:networking/networking.dart';

class RecordingNetworkClient implements NetworkClient {
  Object? nextData;
  Object? nextError;
  NetworkRequest? lastRequest;

  @override
  Future<T> send<T>({
    required NetworkRequest request,
    required NetworkDecoder<T> decoder,
  }) async {
    lastRequest = request;

    final error = nextError;
    if (error != null) {
      throw error;
    }

    return decoder(nextData);
  }
}
