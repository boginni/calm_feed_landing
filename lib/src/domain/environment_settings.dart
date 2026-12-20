class EnvironmentSettings {
  const EnvironmentSettings({
    this.baseUrl = const String.fromEnvironment(
      'BASE_URL',
      defaultValue:
          'https://raw.githubusercontent.com/boginni/calm_feed_landing/refs/heads/main',
    ),
    this.isProduction = const bool.fromEnvironment('IS_PRODUCTION'),
    this.usesLocalFiles = const bool.fromEnvironment('USES_LOCAL_FILES'),
  });

  final String baseUrl;
  final bool isProduction;

  /// Whether the page reads only its bundled files, never [baseUrl].
  final bool usesLocalFiles;
}
