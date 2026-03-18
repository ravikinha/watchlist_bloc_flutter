import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/constants/app_routes.dart';
import 'core/constants/app_strings.dart';
import 'core/navigation/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/watchlist/data/repositories/sample_watchlist_repository.dart';
import 'features/watchlist/domain/repositories/watchlist_repository.dart';
import 'features/watchlist/presentation/bloc/watchlist_bloc.dart';

void main() {
  final repo = SampleWatchlistRepository();
  runApp(WatchlistApp(repository: repo));
}

class WatchlistApp extends StatelessWidget {
  const WatchlistApp({super.key, required this.repository});

  final WatchlistRepository repository;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<WatchlistBloc>(
          create: (_) {
            final bloc = WatchlistBloc(repository: repository);
            bloc.add(const WatchlistStarted());
            return bloc;
          },
        ),
      ],
      child: MaterialApp(
        title: AppStrings.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        initialRoute: AppRoutes.home,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}

