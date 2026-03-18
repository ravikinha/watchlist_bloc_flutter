import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/models/stock.dart';
import '../../domain/repositories/watchlist_repository.dart';

part 'watchlist_event.dart';
part 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc({required WatchlistRepository repository})
      : _repository = repository,
        super(const WatchlistInitial()) {
    on<WatchlistStarted>(_onStarted);
    on<WatchlistDiscardEdits>(_onDiscardEdits);
    on<WatchlistReorderRequested>(_onReorderRequested);
    on<WatchlistFavouriteToggled>(_onFavouriteToggled);
    on<WatchlistSaved>(_onSaved);
    on<WatchlistItemRemoved>(_onItemRemoved);
    on<WatchlistSortRequested>(_onSortRequested);
    on<WatchlistWatchlistNameChanged>(_onWatchlistNameChanged);
  }

  final WatchlistRepository _repository;

  Future<void> _onStarted(
    WatchlistStarted event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(const WatchlistLoadInProgress());
    try {
      final stocks = await _repository.fetchWatchlist();
      final name = await _repository.fetchWatchlistName();
      emit(WatchlistLoadSuccess(
        stocks: List<Stock>.from(stocks),
        watchlistName: name,
      ));
    } catch (e, st) {
      debugPrint('WatchlistBloc load failed: $e');
      if (kDebugMode) debugPrint(st.toString());
      emit(const WatchlistLoadFailure());
    }
  }

  Future<void> _onDiscardEdits(
    WatchlistDiscardEdits event,
    Emitter<WatchlistState> emit,
  ) async {
    try {
      final stocks = await _repository.fetchWatchlist();
      final name = await _repository.fetchWatchlistName();
      emit(WatchlistLoadSuccess(
        stocks: List<Stock>.from(stocks),
        watchlistName: name,
      ));
    } catch (e, st) {
      debugPrint('WatchlistBloc discard failed: $e');
      if (kDebugMode) debugPrint(st.toString());
      emit(const WatchlistLoadFailure());
    }
  }

  Future<void> _onReorderRequested(
    WatchlistReorderRequested event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    if (currentState is! WatchlistLoadSuccess) return;

    final updated = List<Stock>.from(currentState.stocks);
    var oldI = event.oldIndex;
    var newI = event.newIndex;
    if (newI > oldI) newI -= 1;
    final item = updated.removeAt(oldI);
    updated.insert(newI, item);

    emit(currentState.copyWith(stocks: updated));
  }

  Future<void> _onFavouriteToggled(
    WatchlistFavouriteToggled event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    if (currentState is! WatchlistLoadSuccess) return;

    final updated = currentState.stocks
        .map(
          (s) => s.id == event.id
              ? s.copyWith(isFavourite: !s.isFavourite)
              : s,
        )
        .toList(growable: false);

    emit(currentState.copyWith(stocks: updated));
  }

  Future<void> _onSaved(
    WatchlistSaved event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    if (currentState is! WatchlistLoadSuccess) return;
    await _repository.saveWatchlist(
      currentState.stocks,
      currentState.watchlistName,
    );
  }

  Future<void> _onItemRemoved(
    WatchlistItemRemoved event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    if (currentState is! WatchlistLoadSuccess) return;

    final updated = currentState.stocks
        .where((s) => s.id != event.id)
        .toList(growable: false);
    if (updated.length == currentState.stocks.length) return;

    emit(currentState.copyWith(stocks: updated));
  }

  void _onSortRequested(
    WatchlistSortRequested event,
    Emitter<WatchlistState> emit,
  ) {
    final currentState = state;
    if (currentState is! WatchlistLoadSuccess) return;

    final sorted = List<Stock>.from(currentState.stocks);
    switch (event.mode) {
      case WatchlistSortMode.symbolAsc:
        sorted.sort(
          (a, b) => a.symbol.toLowerCase().compareTo(b.symbol.toLowerCase()),
        );
      case WatchlistSortMode.priceHighToLow:
        sorted.sort((a, b) => b.lastPrice.compareTo(a.lastPrice));
      case WatchlistSortMode.priceLowToHigh:
        sorted.sort((a, b) => a.lastPrice.compareTo(b.lastPrice));
      case WatchlistSortMode.percentChangeHighToLow:
        sorted.sort((a, b) => b.percentChange.compareTo(a.percentChange));
    }
    emit(currentState.copyWith(stocks: sorted));
  }

  void _onWatchlistNameChanged(
    WatchlistWatchlistNameChanged event,
    Emitter<WatchlistState> emit,
  ) {
    final currentState = state;
    if (currentState is! WatchlistLoadSuccess) return;
    final trimmed = event.name.trim();
    if (trimmed.isEmpty) return;
    emit(currentState.copyWith(watchlistName: trimmed));
  }
}
