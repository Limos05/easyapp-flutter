import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../core/app_config.dart';
import '../domain/catalog_item.dart';
import 'catalog_item_dto.dart';

class CatalogApi {
  CatalogApi(this._client, this._config);

  final http.Client _client;
  final AppConfig _config;

  Future<List<CatalogItem>> getItems() async {
    final url = _config.catalogUrl.trim();
    if (url.isEmpty) return [];

    final response = await _client
        .get(Uri.parse(url))
        .timeout(const Duration(seconds: 12));
    if (response.statusCode != 200) {
      throw StateError('La API respondió con estado ${response.statusCode}.');
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    final rows = _readCollection(decoded);
    if (rows is! List) {
      throw const FormatException(
        'No se encontró una lista de elementos en la respuesta de la API.',
      );
    }
    return [
      for (final row in rows.cast<Map<String, dynamic>>())
        CatalogItemDto.fromJson(row).toDomain(),
    ];
  }

  Object? _readCollection(Object? decoded) {
    if (decoded is! Map<String, dynamic>) return decoded;

    final collectionKey = _config.collectionKey.trim();
    if (collectionKey.isNotEmpty) return decoded[collectionKey];

    for (final key in const ['results', 'products']) {
      final value = decoded[key];
      if (value is List) return value;
    }

    final lists = decoded.values.whereType<List>().toList();
    return lists.length == 1 ? lists.single : null;
  }
}
