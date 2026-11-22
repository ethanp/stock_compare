/// One Yahoo Finance search hit: a ticker the user may have meant.
class const TickerMatch({
  required final String symbol,
  required final String companyName,
}) {
  static const _chartableQuoteTypes = {
    'EQUITY',
    'ETF',
    'MUTUALFUND',
    'INDEX',
    'CRYPTOCURRENCY',
    'CURRENCY',
  };

  /// Null for futures, options, and other quotes the chart cannot compare.
  static TickerMatch? fromYahooQuote(Map<String, dynamic> quote) {
    final Object? symbol = quote['symbol'];
    if (symbol is! String || symbol.isEmpty) return null;
    if (!_chartableQuoteTypes.contains(quote['quoteType'])) return null;
    return TickerMatch(
      symbol: symbol,
      companyName:
          (quote['longname'] ?? quote['shortname'] ?? symbol) as String,
    );
  }

  String get chipLabel => '$symbol · $companyName';
}
