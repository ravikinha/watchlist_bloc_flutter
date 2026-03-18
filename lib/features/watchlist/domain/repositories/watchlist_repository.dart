import '../models/stock.dart';

abstract class WatchlistRepository {
  Future<List<Stock>> fetchWatchlist();

  Future<String> fetchWatchlistName();

  Future<void> saveWatchlist(List<Stock> stocks, String watchlistName);
}

