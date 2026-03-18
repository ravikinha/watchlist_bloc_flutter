import 'package:equatable/equatable.dart';

class Stock extends Equatable {
  const Stock({
    required this.id,
    required this.symbol,
    required this.companyName,
    required this.lastPrice,
    required this.priceChange,
    required this.percentChange,
    required this.exchange,
    required this.segment,
    this.isFavourite = false,
  });

  final String id;
  final String symbol;
  final String companyName;
  final double lastPrice;
  final double priceChange;
  final double percentChange;
  final String exchange;
  final String segment; // EQ, Monthly, IDX etc
  final bool isFavourite;

  String get exchangeSegment => '$exchange | $segment';

  // indices show "IDX" only, rest show "NSE | EQ"
  String get listingSubtitle =>
      segment == 'IDX' ? 'IDX' : '$exchange | $segment';

  bool get isGain => priceChange > 0;

  bool get isNeutral =>
      priceChange == 0 && percentChange == 0;

  Stock copyWith({
    String? id,
    String? symbol,
    String? companyName,
    double? lastPrice,
    double? priceChange,
    double? percentChange,
    String? exchange,
    String? segment,
    bool? isFavourite,
  }) {
    return Stock(
      id: id ?? this.id,
      symbol: symbol ?? this.symbol,
      companyName: companyName ?? this.companyName,
      lastPrice: lastPrice ?? this.lastPrice,
      priceChange: priceChange ?? this.priceChange,
      percentChange: percentChange ?? this.percentChange,
      exchange: exchange ?? this.exchange,
      segment: segment ?? this.segment,
      isFavourite: isFavourite ?? this.isFavourite,
    );
  }

  @override
  List<Object?> get props => [
        id,
        symbol,
        companyName,
        lastPrice,
        priceChange,
        percentChange,
        exchange,
        segment,
        isFavourite,
      ];
}

