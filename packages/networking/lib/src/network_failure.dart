enum NetworkFailureType {
  cancelled,
  network,
  timeout,
  unauthorized,
  forbidden,
  notFound,
  conflict,
  validation,
  server,
  serialization,
  unknown,
}

class NetworkFailure {
  const NetworkFailure({
    required this.type,
    required this.message,
    this.statusCode,
  });

  final NetworkFailureType type;
  final String message;
  final int? statusCode;

  bool get isCancelled => type == NetworkFailureType.cancelled;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is NetworkFailure &&
            runtimeType == other.runtimeType &&
            type == other.type &&
            message == other.message &&
            statusCode == other.statusCode;
  }

  @override
  int get hashCode => Object.hash(type, message, statusCode);
}
