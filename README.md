# Plantilla Flutter para Aplicaciones Móviles

Proyecto base con catálogo desde una API, pantalla de detalle y favoritos en SQLite. Puedes probarlo con el catálogo de PetShop y adaptar el modelo al caso que recibas.

## Copiarla a tu repositorio

1. Descomprime el ZIP.
2. Si tu repo está vacío, copia el contenido de la plantilla a la raíz. `pubspec.yaml` y `lib/` deben quedar al mismo nivel que la carpeta oculta `.git` de tu repo. Incluye `.gitignore` y `.metadata` de la plantilla.
3. Si tu repo ya tiene un proyecto, copia la plantilla en una carpeta nueva como `plantilla_movil/`. En VS Code, abre la carpeta que contiene el `pubspec.yaml` de la plantilla.
4. Ejecuta `flutter pub get`, selecciona un emulador Android en VS Code y presiona `F5`. También puedes usar Chrome. Si el navegador no puede cargar una foto remota, la app muestra un ícono de imagen.
5. Revisa los archivos con `git status` antes de hacer el commit.

## Adaptarla a otro enunciado

| Qué quieres cambiar | Archivo |
|---|---|
| URL y ubicación de la lista en el JSON | `lib/features/catalog/infrastructure/catalog_api.dart` |
| Campos de cada elemento | `lib/features/catalog/domain/catalog_item.dart`, método `fromApi` |
| Qué mostrar en el listado y detalle | `lib/features/catalog/presentation/catalog_page.dart` |
| Comportamiento de carga y favoritos | `lib/features/catalog/presentation/catalog_view_model.dart` |
| Campos que se guardan en SQLite | `lib/core/app_database.dart` y los métodos `toRow` y `fromRow` del modelo |

La plantilla admite una lista en la raíz del JSON o dentro de `results`. Si el JSON usa otra clave, cámbiala en `CatalogApi`. Lee un elemento real de la respuesta antes de ajustar `fromApi`.

Primero haz que el catálogo cargue y que un toque abra el detalle. Después ajusta los favoritos u otras funciones según la rúbrica. Si cambias la estructura de la tabla de SQLite en un prototipo, prueba con una instalación limpia o agrega una migración.

La organización por funcionalidades toma como referencia [EasyMovie Flutter](https://github.com/upc-pre-202620-1acc0238-4950/easymovie-mobile-flutter). `core/` contiene la base de datos y el registro de dependencias. `features/catalog/` contiene dominio, casos de uso, infraestructura y presentación.
