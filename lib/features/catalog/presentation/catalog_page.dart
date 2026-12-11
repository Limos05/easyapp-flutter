import 'package:flutter/material.dart';

import '../../../core/app_config.dart';
import '../domain/catalog_item.dart';
import 'catalog_view_model.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({required this.viewModel, super.key});

  final CatalogViewModel viewModel;

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  int _tab = 0;
  CatalogViewModel get _model => widget.viewModel;

  @override
  void initState() {
    super.initState();
    _model.load();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _model,
    builder: (context, _) {
      final isCatalog = _tab == 0;
      final items = isCatalog ? _model.items : _model.favorites;
      final error = isCatalog ? _model.catalogError : _model.favoritesError;
      final emptyMessage = switch ((
        isCatalog,
        appConfig.catalogUrl.trim().isEmpty,
      )) {
        (false, _) => 'Todavía no tienes favoritos.',
        (true, true) => 'Configura la URL de la API en app_config.dart.',
        (true, false) => 'El catálogo está vacío.',
      };
      return Scaffold(
        appBar: AppBar(
          title: Text(isCatalog ? appConfig.appName : 'Favoritos'),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: _model.loading
                  ? const Center(child: CircularProgressIndicator())
                  : error != null
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(error),
                          TextButton(
                            onPressed: _model.load,
                            child: const Text('Reintentar'),
                          ),
                        ],
                      ),
                    )
                  : items.isEmpty
                  ? Center(child: Text(emptyMessage))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return Card(
                          child: ListTile(
                            leading: item.imageUrl.isEmpty
                                ? null
                                : _ItemImage(item: item, size: 48),
                            title: Text(item.title),
                            subtitle: item.subtitle.isEmpty
                                ? null
                                : Text(item.subtitle),
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    _DetailPage(item: item, model: _model),
                              ),
                            ),
                            trailing: isCatalog
                                ? const Icon(Icons.chevron_right)
                                : IconButton(
                                    tooltip: 'Quitar de favoritos',
                                    onPressed: _model.saving
                                        ? null
                                        : () => _toggleFavorite(
                                            context,
                                            _model,
                                            item,
                                          ),
                                    icon: const Icon(Icons.favorite),
                                  ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (index) => setState(() => _tab = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.list_alt),
              label: 'Catálogo',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite),
              label: 'Favoritos',
            ),
          ],
        ),
      );
    },
  );
}

class _DetailPage extends StatelessWidget {
  const _DetailPage({required this.item, required this.model});

  final CatalogItem item;
  final CatalogViewModel model;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                if (item.imageUrl.isNotEmpty) ...[
                  _ItemImage(item: item),
                  const SizedBox(height: 20),
                ],
                Text(item.title, style: theme.textTheme.headlineMedium),
                if (item.subtitle.isNotEmpty)
                  Text(item.subtitle, style: theme.textTheme.titleLarge),
                if (item.description.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(item.description, style: theme.textTheme.bodyLarge),
                ],
                const SizedBox(height: 24),
                ListenableBuilder(
                  listenable: model,
                  builder: (context, _) {
                    final saved = model.isFavorite(item);
                    return FilledButton.icon(
                      onPressed:
                          model.saving ||
                              model.loading ||
                              model.favoritesError != null
                          ? null
                          : () => _toggleFavorite(context, model, item),
                      icon: Icon(
                        saved ? Icons.favorite : Icons.favorite_border,
                      ),
                      label: Text(
                        saved ? 'Quitar de favoritos' : 'Guardar en favoritos',
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ItemImage extends StatelessWidget {
  const _ItemImage({required this.item, this.size});

  final CatalogItem item;
  final double? size;

  @override
  Widget build(BuildContext context) => Image.network(
    item.imageUrl,
    width: size,
    height: size ?? 220,
    fit: BoxFit.contain,
    errorBuilder: (_, _, _) => const SizedBox.shrink(),
  );
}

Future<void> _toggleFavorite(
  BuildContext context,
  CatalogViewModel model,
  CatalogItem item,
) async {
  try {
    await model.toggleFavorite(item);
  } catch (_) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('No se pudo actualizar el favorito.')),
    );
  }
}
