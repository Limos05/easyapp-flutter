import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

import 'database_factory.dart'
    if (dart.library.js_interop) 'database_factory_web.dart';

class AppDatabase {
  Future<Database>? _opening;

  Future<Database> open() async {
    try {
      return await (_opening ??= _open());
    } catch (_) {
      _opening = null;
      rethrow;
    }
  }

  Future<Database> _open() async {
    final factory = catalogDatabaseFactory;
    return factory.openDatabase(
      path.join(await factory.getDatabasesPath(), 'catalog.db'),
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (database, _) => database.execute('''
          CREATE TABLE favorites (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            subtitle TEXT NOT NULL,
            description TEXT NOT NULL,
            image_url TEXT NOT NULL
          )
        '''),
      ),
    );
  }
}
