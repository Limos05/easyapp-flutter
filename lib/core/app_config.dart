class AppConfig {
  const AppConfig({
    required this.catalogUrl,
    required this.collectionKey,
    required this.appName,
  });

  final String catalogUrl;
  final String collectionKey;
  final String appName;
}

const appConfig = AppConfig(
  appName: 'Catálogo',
  catalogUrl: 'https://petapi-591531460223.us-central1.run.app/api/products',
  collectionKey: 'results',
);
