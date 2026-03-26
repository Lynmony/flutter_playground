class AppRuntimeConfig {
  const AppRuntimeConfig({
    required this.apiBaseUrl,
    required this.enableNetworkLogs,
    this.connectTimeout = const Duration(seconds: 15),
    this.receiveTimeout = const Duration(seconds: 15),
    this.sendTimeout = const Duration(seconds: 15),
  });

  factory AppRuntimeConfig.fromEnvironment() {
    final apiBaseUrl = const String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: 'https://jsonplaceholder.typicode.com',
    );

    final enableNetworkLogs = const bool.fromEnvironment(
      'ENABLE_NETWORK_LOGS',
      defaultValue: false,
    );

    return AppRuntimeConfig(
      apiBaseUrl: apiBaseUrl,
      enableNetworkLogs: enableNetworkLogs,
    );
  }

  final String apiBaseUrl;
  final bool enableNetworkLogs;
  final Duration connectTimeout;
  final Duration receiveTimeout;
  final Duration sendTimeout;
}
