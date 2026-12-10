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
    // Ajusta aquí los nombres de los campos al JSON del enunciado.
    final id = json['id'];
    if (id is! num && (id is! String || id.trim().isEmpty)) {
      throw const FormatException('El elemento de la API requiere un id.');
    }
    return CatalogItemDto(
      id: id.toString(),
      title: json['title'] as String? ?? 'Sin título',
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
