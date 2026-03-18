// Basic Flutter widget test for the watchlist app.

import 'package:flutter_test/flutter_test.dart';

import 'package:watchlist_bloc_flutter/features/watchlist/data/repositories/sample_watchlist_repository.dart';
import 'package:watchlist_bloc_flutter/main.dart';

void main() {
  testWidgets('Watchlist app loads and shows Watchlist title', (WidgetTester tester) async {
    await tester.pumpWidget(WatchlistApp(repository: SampleWatchlistRepository()));
    await tester.pumpAndSettle();

    expect(find.text('Watchlist'), findsOneWidget);
  });
}
