# watchlist_bloc_flutter

Flutter app for the 021 Trade watchlist assignment: reorder stocks in a watchlist using drag-and-drop, with state handled by BLoC and sample in-memory data.

## What’s in the app

- **Watchlist screen** – List of stocks (symbol, exchange/segment, LTP, change). Light theme, search bar, “Watchlist 1” tab, Sort by bottom sheet. Edit button opens the edit screen.
- **Edit Watchlist screen** – Reorder via drag handle, remove items with delete. Save persists the new order (and removals) to the repository; back/discard drops changes. Watchlist name is read-only here.
- **Sample data** – A few Indian equities (RELIANCE, HDFCBANK, etc.), indices, and options in `SampleWatchlistRepository`. Order is kept in memory and survives Save.

## Approach

I used **BLoC** so all list changes go through events and the UI only reflects state. Reordering doesn’t hit the repository until the user taps **Save Watchlist**; until then it’s just in-memory state. That way we can discard on back without touching persisted data.

**BLoC events:** `WatchlistStarted` (load), `WatchlistReorderRequested` (drag), `WatchlistItemRemoved` (delete), `WatchlistSaved` (persist), plus `WatchlistDiscardEdits` and a couple of extras (sort, favourite toggle) for the UI. States are the usual initial/loading/success/failure.

**Project structure** is feature-first: `lib/features/watchlist/` has `domain` (Stock model, repository interface), `data` (sample repository with hardcoded list), and `presentation` (bloc, pages, widgets). Shared stuff (theme, routes, strings, dimensions) lives under `lib/core/`.

## Project structure (short)

- `lib/main.dart` – Creates repo and BLoC, provides BLoC at root, dispatches `WatchlistStarted` on startup. MaterialApp with named routes (home → main shell, edit watchlist → edit page).
- `lib/core/` – `app_theme.dart` (light/dark, Plus Jakarta Sans), `app_routes.dart`, `app_router.dart`, `app_strings.dart`, `app_dimensions.dart`.
- `lib/features/watchlist/domain/` – `Stock` model (equatable), `WatchlistRepository` interface.
- `lib/features/watchlist/data/` – `SampleWatchlistRepository` (fetch/save watchlist and name; in-memory).
- `lib/features/watchlist/presentation/` – `WatchlistBloc` + events/states, `WatchlistPage`, `EditWatchlistPage`, `MainShell` (bottom nav), `StockTile`, `MarketIndicesBar`.

## How to run

```bash
flutter pub get
flutter run
```

Pick a device/emulator. App opens on the Watchlist tab. Tap **Edit**, then drag rows by the handle to reorder; tap **Save Watchlist** to persist.

## Dependencies

- `flutter_bloc` – BLoC
- `equatable` – value equality for Stock and bloc states
- `google_fonts` – Plus Jakarta Sans
- `intl` – number formatting for prices

## Repo

Code is in the main branch:  
https://github.com/ravikinha/watchlist_bloc_flutter
