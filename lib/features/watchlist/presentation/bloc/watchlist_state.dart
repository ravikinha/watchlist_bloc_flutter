part of 'watchlist_bloc.dart';

abstract class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

class WatchlistInitial extends WatchlistState {
  const WatchlistInitial();
}

class WatchlistLoadInProgress extends WatchlistState {
  const WatchlistLoadInProgress();
}

class WatchlistLoadSuccess extends WatchlistState {
  const WatchlistLoadSuccess({
    required this.stocks,
    required this.watchlistName,
  });

  final List<Stock> stocks;
  final String watchlistName;

  WatchlistLoadSuccess copyWith({
    List<Stock>? stocks,
    String? watchlistName,
  }) {
    return WatchlistLoadSuccess(
      stocks: stocks ?? this.stocks,
      watchlistName: watchlistName ?? this.watchlistName,
    );
  }

  @override
  List<Object?> get props => [stocks, watchlistName];
}

class WatchlistLoadFailure extends WatchlistState {
  const WatchlistLoadFailure();
}
