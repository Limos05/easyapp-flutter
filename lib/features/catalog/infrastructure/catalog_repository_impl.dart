import 'package:sqflite/sqflite.dart';

import '../../../core/app_database.dart';
import '../domain/catalog_item.dart';
import 'catalog_api.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  CatalogRepositoryImpl(this._api, this._database);

  final CatalogApi _api;
  final AppDatabase _database;

  @override
  Future<List<CatalogItem>> getItems() => _api.getItems();

  @override
  Future<List<CatalogItem>> getFavorites() async {
    final rows = await (await _database.open()).query(
      'favorites',
      orderBy: 'title',
    );
    return rows.map(CatalogItem.fromRow).toList();
  }

  @override
  Future<void> setFavorite(CatalogItem item, bool saved) async {
    final database = await _database.open();
    if (saved) {
      await database.insert(
        'favorites',
        item.toRow(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } else {
      await database.delete('favorites', where: 'id = ?', whereArgs: [item.id]);
    }
  }
}
