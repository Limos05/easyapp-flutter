# Plantilla Flutter para Aplicaciones Móviles

Proyecto base con catálogo desde una API, pantalla de detalle y favoritos en SQLite. Completa el nombre y la URL en `lib/core/app_config.dart` con los datos del enunciado.

La app empieza en el formulario de inicio de sesión. Usa un correo de ejemplo y una contraseña de prueba. El formulario valida los campos localmente y abre el catálogo. El catálogo carga los elementos cuando tiene una URL configurada.

## Usarla desde GitHub

Abre el repositorio plantilla y elige **Use this template → Create a new repository**. Clona la copia y abre en VS Code la carpeta que contiene `pubspec.yaml`.

## Copiarla a un repositorio que ya tienes

1. Descomprime el ZIP.
2. Si tu repo está vacío, copia el contenido de la plantilla a la raíz. `pubspec.yaml` y `lib/` deben quedar al mismo nivel que la carpeta oculta `.git` de tu repo. Incluye `.gitignore` y `.metadata` de la plantilla.
3. Si tu repo ya tiene un proyecto, copia la plantilla en una carpeta nueva como `plantilla_movil/`. En VS Code, abre la carpeta que contiene el `pubspec.yaml` de la plantilla.
4. Ejecuta `flutter pub get`, selecciona un emulador Android en VS Code y presiona `F5`. También puedes usar Chrome.
5. Revisa los archivos con `git status` antes de hacer el commit.

## Adaptarla a otro enunciado

| Qué quieres cambiar | Archivo |
|---|---|
| Nombre de la app y URL del catálogo | `lib/core/app_config.dart` |
| Campos que vienen de la API | `lib/features/catalog/infrastructure/catalog_item_dto.dart`, método `fromJson` |
| Qué mostrar en el listado y detalle | `lib/features/catalog/presentation/catalog_page.dart` |
| Comportamiento de carga y favoritos | `lib/features/catalog/presentation/catalog_view_model.dart` |
| Campos que se guardan en SQLite | `lib/core/app_database.dart` y los métodos `toRow` y `fromRow` del modelo |

El catálogo admite una lista directa, una lista en `results` o `products`, y un objeto con una única lista en su nivel principal. Si la respuesta contiene varias listas y necesitas elegir una en particular, puedes indicar su clave con `collectionKey`. El adaptador admite el nombre en `title` o `name` y la URL de imagen en `image` o `thumbnail`.

Primero haz que el catálogo cargue y que un toque abra el detalle. Después ajusta los favoritos u otras funciones según la rúbrica. Si cambias la estructura de la tabla de SQLite en un prototipo, prueba con una instalación limpia o agrega una migración.

La organización por funcionalidades toma como referencia [EasyMovie Flutter](https://github.com/upc-pre-202620-1acc0238-4950/easymovie-mobile-flutter). La configuración centralizada y el adaptador JSON separado están inspirados en [EasyEvent Flutter](https://github.com/Chebas19/easyvevt-flutter). `core/` contiene la configuración, la base de datos y el registro de dependencias. `features/catalog/` contiene dominio, casos de uso, infraestructura y presentación.
