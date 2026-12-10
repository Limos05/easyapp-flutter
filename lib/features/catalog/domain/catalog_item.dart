class CatalogItem {
  const CatalogItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imageUrl,
  });

  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String imageUrl;

  factory CatalogItem.fromRow(Map<String, Object?> row) => CatalogItem(
    id: row['id'] as String,
    title: row['title'] as String,
    subtitle: row['subtitle'] as String,
    description: row['description'] as String,
    imageUrl: row['image_url'] as String,
  );

  Map<String, Object> toRow() => {
    'id': id,
    'title': title,
    'subtitle': subtitle,
    'description': description,
    'image_url': imageUrl,
  };
}

abstract class CatalogRepository {
  Future<List<CatalogItem>> getItems();
  Future<List<CatalogItem>> getFavorites();
  Future<void> setFavorite(CatalogItem item, bool saved);
}
