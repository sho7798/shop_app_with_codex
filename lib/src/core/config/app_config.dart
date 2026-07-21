class AppConfig {
  const AppConfig({
    required this.apiBaseUrl,
  });

  factory AppConfig.fromEnvironment() {
    return const AppConfig(
      apiBaseUrl: String.fromEnvironment(
        'API_BASE_URL',
        defaultValue: 'https://api.example.com',
      ),
    );
  }

  final String apiBaseUrl;
}
