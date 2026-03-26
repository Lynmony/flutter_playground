class ExploreApiConfig {
  const ExploreApiConfig({
    required this.baseUrl,
    this.defaultHeaders = const {},
    this.highlightsPath = '/posts',
    this.suggestionUploadPath = '/posts',
  });

  final String baseUrl;
  final Map<String, String> defaultHeaders;
  final String highlightsPath;
  final String suggestionUploadPath;
}
