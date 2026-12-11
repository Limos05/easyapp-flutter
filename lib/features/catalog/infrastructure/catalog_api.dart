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
    final rows = decoded is Map ? decoded[_config.collectionKey] : decoded;
    if (rows is! List) {
      throw FormatException(
        'La API debe devolver una lista o la clave "${_config.collectionKey}".',
      );
    }
    return [
      for (final row in rows.cast<Map<String, dynamic>>())
        CatalogItemDto.fromJson(row).toDomain(),
    ];
  }
}
