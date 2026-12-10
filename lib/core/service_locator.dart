import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../features/catalog/application/catalog_use_cases.dart';
import '../features/catalog/domain/catalog_item.dart';
import '../features/catalog/infrastructure/catalog_api.dart';
import '../features/catalog/infrastructure/catalog_repository_impl.dart';
import '../features/catalog/presentation/catalog_view_model.dart';
import 'app_config.dart';
import 'app_database.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton(AppDatabase.new);
  getIt.registerLazySingleton(() => CatalogApi(http.Client(), appConfig));
  getIt.registerLazySingleton<CatalogRepository>(
    () => CatalogRepositoryImpl(getIt<CatalogApi>(), getIt<AppDatabase>()),
  );
  getIt.registerLazySingleton(
    () => GetCatalogUseCase(getIt<CatalogRepository>()),
  );
  getIt.registerLazySingleton(
    () => ManageFavoritesUseCase(getIt<CatalogRepository>()),
  );
  getIt.registerFactory(
    () => CatalogViewModel(
      getIt<GetCatalogUseCase>(),
      getIt<ManageFavoritesUseCase>(),
    ),
  );
}
