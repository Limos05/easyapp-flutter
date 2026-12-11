import '../domain/catalog_item.dart';

class CatalogItemDto {
  const CatalogItemDto({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.price,
  });

  factory CatalogItemDto.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    if (id is! num && (id is! String || id.trim().isEmpty)) {
      throw const FormatException('El elemento de la API requiere un id.');
    }
    final title = json['title'] ?? json['name'];
    if (title is! String || title.trim().isEmpty) {
      throw const FormatException('El elemento de la API requiere un título.');
    }
    return CatalogItemDto(
      id: id.toString(),
      title: title,
      description: json['description'] as String? ?? '',
      imageUrl: (json['image'] ?? json['thumbnail']) as String? ?? '',
      price: num.tryParse(json['price']?.toString() ?? ''),
    );
  }

  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final num? price;

  CatalogItem toDomain() {
    final amount = price;
    return CatalogItem(
      id: id,
      title: title,
      subtitle: amount == null ? '' : 'S/ ${amount.toStringAsFixed(2)}',
      description: description,
      imageUrl: imageUrl,
    );
  }
}
