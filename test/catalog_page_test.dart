import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plantilla_movil/core/service_locator.dart';
import 'package:plantilla_movil/features/catalog/application/catalog_use_cases.dart';
import 'package:plantilla_movil/features/catalog/domain/catalog_item.dart';
import 'package:plantilla_movil/features/catalog/presentation/catalog_page.dart';
import 'package:plantilla_movil/features/catalog/presentation/catalog_view_model.dart';
import 'package:plantilla_movil/main.dart';

void main() {
  testWidgets('El login valida los campos y abre el catálogo de práctica', (
    tester,
  ) async {
    final repository = _ExampleCatalog();
    getIt.registerFactory(
      () => CatalogViewModel(
        GetCatalogUseCase(repository),
        ManageFavoritesUseCase(repository),
      ),
    );
    addTearDown(getIt.reset);
    await tester.pumpWidget(const CatalogApp());
    await tester.pumpAndSettle();

    expect(find.text('Iniciar sesión'), findsOneWidget);
    await tester.tap(find.text('Ingresar'));
    await tester.pumpAndSettle();
    expect(find.text('Ingresa un correo válido.'), findsOneWidget);
    expect(find.text('Ingresa una contraseña.'), findsOneWidget);

    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(2));
    await tester.enterText(fields.first, 'correo@example.org');
    await tester.enterText(fields.last, 'contraseña');
    expect(tester.widget<TextField>(fields.last).obscureText, isTrue);
    await tester.tap(find.text('Ingresar'));
    await tester.pumpAndSettle();
    expect(find.text('Iniciar sesión'), findsNothing);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Snack'), findsOneWidget);
  });

  testWidgets('Abre el detalle y permite guardar y quitar un favorito', (
    tester,
  ) async {
    final repository = _ExampleCatalog();
    final model = CatalogViewModel(
      GetCatalogUseCase(repository),
      ManageFavoritesUseCase(repository),
    );
    await tester.pumpWidget(MaterialApp(home: CatalogPage(viewModel: model)));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Snack'));
    await tester.pumpAndSettle();
    expect(find.text('Alimento para mascotas'), findsOneWidget);
    await tester.tap(find.text('Guardar en favoritos'));
    await tester.pumpAndSettle();
    expect(repository.favorites.single.id, '1');

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favoritos'));
    await tester.pumpAndSettle();
    expect(find.text('Snack'), findsOneWidget);
    await tester.tap(find.byTooltip('Quitar de favoritos'));
    await tester.pumpAndSettle();
    expect(find.text('Todavía no tienes favoritos.'), findsOneWidget);
  });
}

class _ExampleCatalog implements CatalogRepository {
  final favorites = <CatalogItem>[];

  @override
  Future<List<CatalogItem>> getItems() async => const [
    CatalogItem(
      id: '1',
      title: 'Snack',
      subtitle: 'S/ 18.99',
      description: 'Alimento para mascotas',
      imageUrl: '',
    ),
  ];

  @override
  Future<List<CatalogItem>> getFavorites() async => [...favorites];

  @override
  Future<void> setFavorite(CatalogItem item, bool saved) async {
    if (saved) {
      favorites.add(item);
    } else {
      favorites.removeWhere((favorite) => favorite.id == item.id);
    }
  }
}
