import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:watchlist_bloc_flutter/core/constants/app_dimensions.dart';
import 'package:watchlist_bloc_flutter/core/constants/app_strings.dart';

import '../../domain/models/stock.dart';
import '../bloc/watchlist_bloc.dart';

class EditWatchlistPage extends StatelessWidget {
  const EditWatchlistPage({super.key, this.onSaved});

  // optional callback after save & pop (e.g. show snackbar)
  final VoidCallback? onSaved;

  void _discardAndPop(BuildContext context) {
    context.read<WatchlistBloc>().add(const WatchlistDiscardEdits());
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        if (state is! WatchlistLoadSuccess) {
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.of(context).pop(),
              ),
              title: const Text(AppStrings.editWatchlist),
            ),
            body: SafeArea(
              top: false,
              left: true,
              right: true,
              child: state is WatchlistLoadFailure
                  ? Center(
                      child: FilledButton(
                        onPressed: () => context
                            .read<WatchlistBloc>()
                            .add(const WatchlistStarted()),
                        child: const Text(AppStrings.retry),
                      ),
                    )
                  : const Center(child: CircularProgressIndicator()),
            ),
          );
        }

        final name = state.watchlistName;
        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => _discardAndPop(context),
            ),
            title: Text('Edit $name'),
          ),
          body: SafeArea(
            top: false,
            left: true,
            right: true,
            bottom: false,
            child: _EditWatchlistBody(
              stocks: state.stocks,
              watchlistName: name,
            ),
          ),
          bottomNavigationBar: SafeArea(
            top: false,
            left: true,
            right: true,
            maintainBottomViewPadding: true,
            minimum: const EdgeInsets.fromLTRB(
              AppDimensions.bottomBarPaddingHorizontal,
              AppDimensions.bottomBarPaddingVertical,
              AppDimensions.bottomBarPaddingHorizontal,
              AppDimensions.bottomBarPaddingVertical,
            ),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      showDialog<void>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: Colors.white,
                          title: const Text(
                            AppStrings.editOtherWatchlistsDialogTitle,
                          ),
                          content: const Text(
                            AppStrings.editOtherWatchlistsDialogContent,
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text(AppStrings.ok),
                            ),
                          ],
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(
                        double.infinity,
                        AppDimensions.buttonMinHeight,
                      ),
                      side: const BorderSide(color: Colors.black),
                      foregroundColor: Colors.black,
                    ),
                    child: const Text(AppStrings.editOtherWatchlists),
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: () {
                      context.read<WatchlistBloc>().add(const WatchlistSaved());
                      Navigator.of(context).pop();
                      onSaved?.call();
                    },
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(
                        double.infinity,
                        AppDimensions.buttonMinHeight,
                      ),
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(AppStrings.saveWatchlist),
                  ),
                ],
              ),
          ),
        );
      },
    );
  }
}

class _EditWatchlistBody extends StatelessWidget {
  const _EditWatchlistBody({
    required this.stocks,
    required this.watchlistName,
  });

  final List<Stock> stocks;
  final String watchlistName;

  @override
  Widget build(BuildContext context) {
    if (stocks.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            AppStrings.noInstrumentsToReorder,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Material(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              child: Text(
                watchlistName,
                style: TextStyle(
                  color: Colors.grey.shade800,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: ReorderableListView.builder(
            itemCount: stocks.length,
            onReorder: (oldIndex, newIndex) {
              context.read<WatchlistBloc>().add(
                    WatchlistReorderRequested(
                      oldIndex: oldIndex,
                      newIndex: newIndex,
                    ),
                  );
            },
            proxyDecorator: (child, index, animation) {
              return Material(
                elevation: 6,
                color: Colors.white,
                shadowColor: Colors.black26,
                child: child,
              );
            },
            itemBuilder: (context, index) {
              final stock = stocks[index];
              return _EditWatchlistTile(
                key: ValueKey(stock.id),
                index: index,
                stock: stock,
                onDelete: () {
                  context
                      .read<WatchlistBloc>()
                      .add(WatchlistItemRemoved(stock.id));
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _EditWatchlistTile extends StatelessWidget {
  const _EditWatchlistTile({
    super.key,
    required this.index,
    required this.stock,
    required this.onDelete,
  });

  final int index;
  final Stock stock;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: key,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            ReorderableDragStartListener(
              index: index,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(
                  Icons.drag_handle,
                  size: 26,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
            Expanded(
              child: Text(
                stock.symbol,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: onDelete,
              color: Colors.black87,
            ),
          ],
        ),
      ),
    );
  }
}
