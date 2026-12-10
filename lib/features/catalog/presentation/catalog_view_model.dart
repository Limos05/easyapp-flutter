import 'package:flutter/foundation.dart';

import '../application/catalog_use_cases.dart';
import '../domain/catalog_item.dart';

class CatalogViewModel extends ChangeNotifier {
  CatalogViewModel(this._catalog, this._favorites);

  final GetCatalogUseCase _catalog;
  final ManageFavoritesUseCase _favorites;
  List<CatalogItem> items = [];
  List<CatalogItem> favorites = [];
  bool loading = false;
  bool saving = false;
  String? catalogError;
  String? favoritesError;
  bool _disposed = false;

  bool isFavorite(CatalogItem item) =>
      favorites.any((value) => value.id == item.id);

  Future<void> load() async {
    if (loading || saving) return;
    loading = true;
    catalogError = null;
    favoritesError = null;
    notifyListeners();
    await Future.wait([_loadCatalog(), _loadFavorites()]);
    loading = false;
    if (!_disposed) notifyListeners();
  }

  Future<void> _loadCatalog() async {
    try {
      items = await _catalog.execute();
    } catch (_) {
      catalogError = 'No se pudo cargar el catálogo.';
    }
  }

  Future<void> _loadFavorites() async {
    try {
      favorites = await _favorites.load();
    } catch (_) {
      favoritesError = 'No se pudieron leer los favoritos.';
    }
  }

  Future<void> toggleFavorite(CatalogItem item) async {
    if (saving || loading || favoritesError != null) return;
    saving = true;
    notifyListeners();
    try {
      final saved = !isFavorite(item);
      await _favorites.setSaved(item, saved);
      favorites = [
        for (final favorite in favorites)
          if (favorite.id != item.id) favorite,
        if (saved) item,
      ];
    } finally {
      saving = false;
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
