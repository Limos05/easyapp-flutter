import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:plantilla_movil/features/catalog/infrastructure/catalog_api.dart';

void main() {
  const item = '{"id":4,"title":"Snack","price":18.99,"image":""}';

  for (final json in ['[$item]', '{"results":[$item]}']) {
    test('Lee el catálogo desde $json', () async {
      final api = CatalogApi(MockClient((_) async => http.Response(json, 200)));
      final result = (await api.getItems()).single;
      expect(result.id, '4');
      expect(result.title, 'Snack');
      expect(result.subtitle, 'S/ 18.99');
    });
  }

  test('Informa cuando la API devuelve un error HTTP', () {
    final api = CatalogApi(
      MockClient((_) async => http.Response('Service unavailable', 503)),
    );
    expect(api.getItems(), throwsStateError);
  });
}
