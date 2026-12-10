import 'dart:convert';

import 'package:http/http.dart' as http;

import '../domain/catalog_item.dart';

class CatalogApi {
  CatalogApi(this._client);

  final http.Client _client;

  // Cambia la URL y la clave `results` según el API del enunciado.
  static final _endpoint = Uri.parse(
    'https://petapi-591531460223.us-central1.run.app/api/products',
  );

  Future<List<CatalogItem>> getItems() async {
    final response = await _client
        .get(_endpoint)
        .timeout(const Duration(seconds: 12));
    if (response.statusCode != 200) {
      throw StateError('La API respondió con estado ${response.statusCode}.');
    }

    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    final rows = decoded is List ? decoded : decoded['results'] as List;
    return rows.cast<Map<String, dynamic>>().map(CatalogItem.fromApi).toList();
  }
}
