import 'package:flutter/material.dart';

import 'core/app_config.dart';
import 'core/service_locator.dart';
import 'features/auth/presentation/login_page.dart';
import 'features/catalog/presentation/catalog_page.dart';
import 'features/catalog/presentation/catalog_view_model.dart';

void main() {
  setupDependencies();
  runApp(const CatalogApp());
}

class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF126452)),
        useMaterial3: true,
      ),
      home: appConfig.catalogUrl.trim().isEmpty
          ? const LoginPage()
          : CatalogPage(viewModel: getIt<CatalogViewModel>()),
    );
  }
}
