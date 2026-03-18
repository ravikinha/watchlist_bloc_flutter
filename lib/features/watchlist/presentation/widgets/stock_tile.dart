import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:watchlist_bloc_flutter/core/constants/app_dimensions.dart';

import '../../domain/models/stock.dart';

// One row in watchlist symbol + exchange on left, price + change on right
class StockTile extends StatelessWidget {
  const StockTile({
    super.key,
    required this.stock,
  });

  final Stock stock;

  static final _priceFmt = NumberFormat('#,##,###.00', 'en_IN');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final Color priceColor = stock.isNeutral
        ? colorScheme.onSurfaceVariant
        : stock.isGain
            ? colorScheme.primary
            : colorScheme.error;

    final changeText = stock.isNeutral
        ? '${stock.priceChange.toStringAsFixed(2)} ${stock.percentChange.toStringAsFixed(2)}%'
        : '${stock.priceChange >= 0 ? '+' : ''}${stock.priceChange.toStringAsFixed(2)} (${stock.percentChange.toStringAsFixed(2)}%)';

    final titleStyle = (textTheme.titleMedium ?? textTheme.bodyLarge)!
        .copyWith(
      fontWeight: FontWeight.w700,
      color: colorScheme.onSurface,
      letterSpacing: 0.2,
    );
    final bodyStyle = (textTheme.bodySmall ?? textTheme.bodyMedium)!
        .copyWith(
      color: colorScheme.onSurfaceVariant,
      fontSize: AppDimensions.fontSizeSmall,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.tilePaddingHorizontal,
        vertical: AppDimensions.tilePaddingVertical,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(stock.symbol.toUpperCase(), style: titleStyle),
                const SizedBox(height: AppDimensions.paddingXSmall),
                Text(
                  stock.listingSubtitle,
                  style: bodyStyle,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _priceFmt.format(stock.lastPrice),
                style: titleStyle.copyWith(color: priceColor),
              ),
              const SizedBox(height: AppDimensions.paddingXSmall),
              Text(
                changeText,
                style: bodyStyle.copyWith(
                  color: priceColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
