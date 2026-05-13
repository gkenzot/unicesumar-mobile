import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../models/filme_item.dart';
import '../pages/catalog_page.dart';
import '../pages/detalhes_filme_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => <AutoRoute>[
        AutoRoute(page: CatalogRoute.page, initial: true),
        AutoRoute(page: DetalhesFilmeRoute.page),
      ];
}
