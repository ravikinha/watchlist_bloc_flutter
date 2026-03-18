import 'dart:async';

import '../../domain/models/stock.dart';
import '../../domain/repositories/watchlist_repository.dart';

class SampleWatchlistRepository implements WatchlistRepository {
  SampleWatchlistRepository();

  List<Stock> _stocks = List<Stock>.from(_initialStocks);
  String _watchlistName = 'Watchlist 1';

  static final List<Stock> _initialStocks = [
    const Stock(
      id: 'RELIANCE-NSE',
      symbol: 'RELIANCE',
      companyName: 'Reliance Industries',
      lastPrice: 1374.00,
      priceChange: -4.50,
      percentChange: -0.33,
      exchange: 'NSE',
      segment: 'EQ',
    ),
    const Stock(
      id: 'HDFCBANK-NSE',
      symbol: 'HDFCBANK',
      companyName: 'HDFC Bank',
      lastPrice: 966.85,
      priceChange: 0.85,
      percentChange: 0.09,
      exchange: 'NSE',
      segment: 'EQ',
    ),
    const Stock(
      id: 'ASIANPAINT-NSE',
      symbol: 'ASIANPAINT',
      companyName: 'Asian Paints',
      lastPrice: 2537.40,
      priceChange: 6.60,
      percentChange: 0.26,
      exchange: 'NSE',
      segment: 'EQ',
    ),
    const Stock(
      id: 'NIFTYIT-IDX',
      symbol: 'Nifty IT',
      companyName: 'Nifty IT Index',
      lastPrice: 35187.55,
      priceChange: 877.11,
      percentChange: 2.56,
      exchange: 'NSE',
      segment: 'IDX',
    ),
    const Stock(
      id: 'RELIANCE-SEP-1880-CE',
      symbol: 'RELIANCE SEP 1880 CE',
      companyName: 'RELIANCE SEP 1880 CE',
      lastPrice: 0.00,
      priceChange: 0.00,
      percentChange: 0.00,
      exchange: 'NSE',
      segment: 'Monthly',
    ),
    const Stock(
      id: 'RELIANCE-SEP-1370-PE',
      symbol: 'RELIANCE SEP 1370 PE',
      companyName: 'RELIANCE SEP 1370 PE',
      lastPrice: 19.20,
      priceChange: 1.00,
      percentChange: 5.49,
      exchange: 'NSE',
      segment: 'Monthly',
    ),
    const Stock(
      id: 'MRF-NSE',
      symbol: 'MRF',
      companyName: 'MRF Limited',
      lastPrice: 147625.00,
      priceChange: 550.00,
      percentChange: 0.37,
      exchange: 'NSE',
      segment: 'EQ',
    ),
    const Stock(
      id: 'MRF-BSE',
      symbol: 'MRF',
      companyName: 'MRF Limited',
      lastPrice: 147439.45,
      priceChange: 463.80,
      percentChange: 0.32,
      exchange: 'BSE',
      segment: 'EQ',
    ),
  ];

  @override
  Future<List<Stock>> fetchWatchlist() async {
    // Simulate network delay for a more realistic demo.
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return List<Stock>.unmodifiable(_stocks);
  }

  @override
  Future<String> fetchWatchlistName() async {
    await Future<void>.delayed(const Duration(milliseconds: 50));
    return _watchlistName;
  }

  @override
  Future<void> saveWatchlist(List<Stock> stocks, String watchlistName) async {
    _stocks = List<Stock>.from(stocks);
    _watchlistName = watchlistName;
  }
}

