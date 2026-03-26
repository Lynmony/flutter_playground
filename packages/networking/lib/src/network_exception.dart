import 'network_failure.dart';

class NetworkException implements Exception {
  const NetworkException(this.failure);

  final NetworkFailure failure;

  @override
  String toString() {
    return 'NetworkException(type: ${failure.type}, message: ${failure.message})';
  }
}
