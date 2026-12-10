class CatalogItem {
  const CatalogItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.imageUrl,
  });

  // Adapta estos campos al JSON del enunciado.
  factory CatalogItem.fromApi(Map<String, dynamic> json) {
    final price = json['price'] as num?;
    return CatalogItem(
      id: json['id'].toString(),
      title: json['title'] as String,
      subtitle: price == null ? '' : 'S/ ${price.toStringAsFixed(2)}',
      description: json['description'] as String? ?? '',
      imageUrl: json['image'] as String? ?? '',
    );
  }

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
