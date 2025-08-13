class AppConfig {

  factory AppConfig.fromEnv({
    required String groqApiKey,
  }) {
    return AppConfig(
      groqApiKey: groqApiKey,
    );
  }

  const AppConfig({
    required this.groqApiKey,
  });
  final String groqApiKey;
}
