import 'package:easyapp_flutter/core/app_config.dart';
import 'package:easyapp_flutter/features/catalog/infrastructure/catalog_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  const testConfig = AppConfig(
    appName: '',
    catalogUrl: 'https://example.org/products',
    collectionKey: 'results',
  );
  const item = '{"id":4,"title":"Snack","price":18.99,"image":""}';

  test('Devuelve un catálogo vacío antes de configurar la URL', () async {
    final api = CatalogApi(
      MockClient((_) async => fail('La API no debe recibir la solicitud.')),
      const AppConfig(appName: '', catalogUrl: '', collectionKey: ''),
    );
    expect(await api.getItems(), isEmpty);
  });

  for (final json in ['[$item]', '{"results":[$item]}']) {
    test('Lee el catálogo desde $json', () async {
      final api = CatalogApi(
        MockClient((_) async => http.Response(json, 200)),
        testConfig,
      );
      final result = (await api.getItems()).single;
      expect(result.id, '4');
      expect(result.title, 'Snack');
      expect(result.subtitle, 'S/ 18.99');
    });
  }

  test(
    'Lee una clave personalizada y traduce thumbnail y precio de texto',
    () async {
      const config = AppConfig(
        appName: 'Ejemplo',
        catalogUrl: 'https://example.org/products?limit=5',
        collectionKey: 'products',
      );
      final api = CatalogApi(
        MockClient((request) async {
          expect(request.url, Uri.parse(config.catalogUrl));
          return http.Response(
            '{"products":[{"id":"p1","title":"Comida","price":"13.50","thumbnail":"https://example.org/a.png"}]}',
            200,
          );
        }),
        config,
      );

      final item = (await api.getItems()).single;
      expect(item.id, 'p1');
      expect(item.imageUrl, 'https://example.org/a.png');
      expect(item.subtitle, 'S/ 13.50');
    },
  );

  test('Informa cuando la respuesta utiliza otra clave', () {
    final api = CatalogApi(
      MockClient((_) async => http.Response('{"products":[]}', 200)),
      testConfig,
    );
    expect(api.getItems(), throwsFormatException);
  });

  test('Informa cuando la API devuelve un error HTTP', () {
    final api = CatalogApi(
      MockClient((_) async => http.Response('Service unavailable', 503)),
      testConfig,
    );
    expect(api.getItems(), throwsStateError);
  });
}
