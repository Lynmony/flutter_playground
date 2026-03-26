typedef NetworkLogWriter = void Function(String message);

class NetworkClientConfig {
  const NetworkClientConfig({
    this.baseUrl,
    this.defaultHeaders = const {'Accept': 'application/json'},
    this.connectTimeout = const Duration(seconds: 15),
    this.receiveTimeout = const Duration(seconds: 15),
    this.sendTimeout = const Duration(seconds: 15),
    this.enableLogs = false,
    this.logWriter,
  });

  final String? baseUrl;
  final Map<String, String> defaultHeaders;
  final Duration connectTimeout;
  final Duration receiveTimeout;
  final Duration sendTimeout;
  final bool enableLogs;
  final NetworkLogWriter? logWriter;
}
