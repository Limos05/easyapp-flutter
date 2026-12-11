class AppConfig {
  const AppConfig({
    required this.catalogUrl,
    this.collectionKey = '',
    required this.appName,
  });

  final String catalogUrl;
  final String collectionKey;
  final String appName;
}

const appConfig = AppConfig(appName: '', catalogUrl: '');
