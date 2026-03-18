import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:watchlist_bloc_flutter/core/constants/app_dimensions.dart';
import 'package:watchlist_bloc_flutter/core/constants/app_routes.dart';
import 'package:watchlist_bloc_flutter/core/constants/app_strings.dart';

import '../../domain/models/stock.dart';
import '../bloc/watchlist_bloc.dart';
import '../widgets/market_indices_bar.dart';
import '../widgets/stock_tile.dart';

class WatchlistPage extends StatefulWidget {
  const WatchlistPage({super.key});

  @override
  State<WatchlistPage> createState() => _WatchlistPageState();
}

class _WatchlistPageState extends State<WatchlistPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _selectedWatchlistTab = 0;

  static const _tabLabels = [
    AppStrings.watchlist1,
    AppStrings.watchlist5,
    AppStrings.watchlist6,
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Stock> _filterStocks(List<Stock> stocks) {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return stocks;
    return stocks
        .where(
          (s) =>
              s.symbol.toLowerCase().contains(q) ||
              s.companyName.toLowerCase().contains(q) ||
              s.listingSubtitle.toLowerCase().contains(q),
        )
        .toList();
  }

  void _openSortSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        top: false,
        maintainBottomViewPadding: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(AppDimensions.paddingLarge),
                child: Text(
                  AppStrings.sortBy,
                  style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              _SortTile(
                label: AppStrings.sortSymbolAtoZ,
                onTap: () {
                  context
                      .read<WatchlistBloc>()
                      .add(const WatchlistSortRequested(WatchlistSortMode.symbolAsc));
                  Navigator.pop(ctx);
                },
              ),
              _SortTile(
                label: AppStrings.sortPriceHighToLow,
                onTap: () {
                  context.read<WatchlistBloc>().add(
                        const WatchlistSortRequested(
                          WatchlistSortMode.priceHighToLow,
                        ),
                      );
                  Navigator.pop(ctx);
                },
              ),
              _SortTile(
                label: AppStrings.sortPriceLowToHigh,
                onTap: () {
                  context.read<WatchlistBloc>().add(
                        const WatchlistSortRequested(
                          WatchlistSortMode.priceLowToHigh,
                        ),
                      );
                  Navigator.pop(ctx);
                },
              ),
              _SortTile(
                label: AppStrings.sortPercentChangeHighToLow,
                onTap: () {
                  context.read<WatchlistBloc>().add(
                        const WatchlistSortRequested(
                          WatchlistSortMode.percentChangeHighToLow,
                        ),
                      );
                  Navigator.pop(ctx);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<WatchlistBloc, WatchlistState>(
        builder: (context, state) {
          switch (state) {
            case WatchlistInitial():
            case WatchlistLoadInProgress():
              return const Column(
                children: [
                  MarketIndicesBar(),
                  Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ],
              );
            case WatchlistLoadFailure():
              return Column(
                children: [
                  const MarketIndicesBar(),
                  Expanded(
                    child: _ErrorView(
                      onRetry: () => context
                          .read<WatchlistBloc>()
                          .add(const WatchlistStarted()),
                    ),
                  ),
                ],
              );
            case WatchlistLoadSuccess(:final stocks):
              if (stocks.isEmpty && _selectedWatchlistTab == 0) {
                return Column(
                  children: [
                    const MarketIndicesBar(),
                    Expanded(child: _buildChrome(context, stocks)),
                  ],
                );
              }
              return Column(
                children: [
                  const MarketIndicesBar(),
                  Expanded(child: _buildChrome(context, stocks)),
                ],
              );
            default:
              return const SizedBox.shrink();
          }
        },
      ),
    );
  }

  Widget _buildChrome(BuildContext context, List<Stock> stocks) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppDimensions.paddingLarge,
            AppDimensions.paddingSmall,
            AppDimensions.paddingLarge,
            AppDimensions.paddingSmall,
          ),
          child: TextField(
            controller: _searchController,
            onChanged: (v) => setState(() => _searchQuery = v),
            decoration: InputDecoration(
              hintText: AppStrings.searchForInstruments,
              hintStyle: TextStyle(
                color: Colors.grey.shade600,
                fontSize: AppDimensions.fontSizeBody,
              ),
              prefixIcon: Icon(Icons.search, size: 22, color: Colors.grey.shade600),
              filled: true,
              fillColor: Colors.grey.shade200,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        SizedBox(
          height: 40,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: _tabLabels.length,
            itemBuilder: (context, i) {
              final selected = _selectedWatchlistTab == i;
              return GestureDetector(
                onTap: () => setState(() => _selectedWatchlistTab = i),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        _tabLabels[i],
                        style: TextStyle(
                          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                          fontSize: 14,
                          color: selected ? Colors.black : Colors.grey.shade500,
                        ),
                      ),
                      const SizedBox(height: 6),
                      if (selected)
                        Container(
                          height: 2,
                          width: 72,
                          color: Colors.black,
                        )
                      else
                        const SizedBox(height: 2),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              OutlinedButton.icon(
                onPressed: () => _openSortSheet(context),
                icon: Icon(Icons.tune, size: 18, color: Colors.grey.shade700),
                label: Text(
                  AppStrings.sortBy,
                  style: TextStyle(
                    color: Colors.grey.shade800,
                    fontSize: AppDimensions.fontSizeBody,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.grey.shade300),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () {
                  void onSaved() {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text(AppStrings.watchlistSaved),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  }
                  Navigator.of(context).pushNamed<void>(
                    AppRoutes.editWatchlist,
                    arguments: onSaved,
                  );
                },
                icon: const Icon(Icons.edit_outlined, size: 20),
                label: const Text(AppStrings.edit),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Expanded(
          child: _selectedWatchlistTab == 0
              ? _buildInstrumentList(stocks)
              : _OtherWatchlistEmpty(tabName: _tabLabels[_selectedWatchlistTab]),
        ),
      ],
    );
  }

  Widget _buildInstrumentList(List<Stock> stocks) {
    if (stocks.isEmpty) {
      return Center(
        child: Text(
          AppStrings.noInstrumentsInWatchlist,
          style: const TextStyle(color: Colors.grey),
        ),
      );
    }
    final filtered = _filterStocks(stocks);
    if (filtered.isEmpty) {
      return Center(
        child: Text(
          '${AppStrings.noMatchesFor} "$_searchQuery"',
          style: TextStyle(color: Colors.grey.shade600),
        ),
      );
    }
    return ListView.separated(
      itemCount: filtered.length,
      separatorBuilder: (context, index) => Divider(
        height: AppDimensions.listDividerHeight,
        thickness: AppDimensions.listDividerHeight,
        color: Colors.grey.shade300,
      ),
      itemBuilder: (context, index) => StockTile(stock: filtered[index]),
    );
  }
}

class _OtherWatchlistEmpty extends StatelessWidget {
  const _OtherWatchlistEmpty({required this.tabName});

  final String tabName;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          AppStrings.noInstrumentsInTab.replaceFirst('%s', tabName),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 15,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}

class _SortTile extends StatelessWidget {
  const _SortTile({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label),
      onTap: onTap,
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(AppStrings.somethingWentWrong),
          const SizedBox(height: AppDimensions.paddingSmall),
          FilledButton(
            onPressed: onRetry,
            child: const Text(AppStrings.retry),
          ),
        ],
      ),
    );
  }
}
