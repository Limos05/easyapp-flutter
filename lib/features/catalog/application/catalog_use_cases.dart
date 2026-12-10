import '../domain/catalog_item.dart';

class GetCatalogUseCase {
  const GetCatalogUseCase(this._repository);

  final CatalogRepository _repository;

  Future<List<CatalogItem>> execute() => _repository.getItems();
}

class ManageFavoritesUseCase {
  const ManageFavoritesUseCase(this._repository);

  final CatalogRepository _repository;

  Future<List<CatalogItem>> load() => _repository.getFavorites();

  Future<void> setSaved(CatalogItem item, bool saved) =>
      _repository.setFavorite(item, saved);
}
