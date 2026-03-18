import 'package:flutter/material.dart';

import '../constants/app_routes.dart';
import '../../features/watchlist/presentation/pages/edit_watchlist_page.dart';
import '../../features/watchlist/presentation/pages/main_shell.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const MainShell(),
        );
      case AppRoutes.editWatchlist:
        final onSaved = settings.arguments is VoidCallback
            ? settings.arguments as VoidCallback?
            : null;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => EditWatchlistPage(onSaved: onSaved),
        );
      default:
        // unknown route -> go home
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const MainShell(),
        );
    }
  }
}
