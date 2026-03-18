part of 'watchlist_bloc.dart';

enum WatchlistSortMode {
  symbolAsc,
  priceHighToLow,
  priceLowToHigh,
  percentChangeHighToLow,
}

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object?> get props => [];
}

class WatchlistStarted extends WatchlistEvent {
  const WatchlistStarted();
}

class WatchlistDiscardEdits extends WatchlistEvent {
  const WatchlistDiscardEdits();
}

class WatchlistReorderRequested extends WatchlistEvent {
  const WatchlistReorderRequested({
    required this.oldIndex,
    required this.newIndex,
  });

  final int oldIndex;
  final int newIndex;

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

class WatchlistFavouriteToggled extends WatchlistEvent {
  const WatchlistFavouriteToggled(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

class WatchlistSaved extends WatchlistEvent {
  const WatchlistSaved();
}

class WatchlistItemRemoved extends WatchlistEvent {
  const WatchlistItemRemoved(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

class WatchlistSortRequested extends WatchlistEvent {
  const WatchlistSortRequested(this.mode);

  final WatchlistSortMode mode;

  @override
  List<Object?> get props => [mode];
}

class WatchlistWatchlistNameChanged extends WatchlistEvent {
  const WatchlistWatchlistNameChanged(this.name);

  final String name;

  @override
  List<Object?> get props => [name];
}
