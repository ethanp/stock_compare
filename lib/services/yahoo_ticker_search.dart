import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:stock_compare/model/ticker_match.dart';

/// Finds tickers by company name or partial symbol ("intel" → INTC).
class YahooTickerSearch({http.Client? httpClient}) {
  final http.Client _httpClient = httpClient ?? http.Client();

  Future<List<TickerMatch>> matchesFor(String query) async {
    final Uri searchUri = Uri.https(
      'query2.finance.yahoo.com',
      '/v1/finance/search',
      {
        'q': query.trim(),
        'quotesCount': '8',
        'newsCount': '0',
        'listsCount': '0',
      },
    );
    final http.Response response = await _httpClient.get(
      searchUri,
      headers: const {'User-Agent': 'Mozilla/5.0'},
    );
    if (response.statusCode != 200) {
      throw http.ClientException(
        'Ticker search failed (${response.statusCode})',
        searchUri,
      );
    }
    final searchJson = jsonDecode(response.body) as Map<String, dynamic>;
    final quotes = (searchJson['quotes'] as List<dynamic>? ?? const []);
    return quotes
        .whereType<Map<String, dynamic>>()
        .map(TickerMatch.fromYahooQuote)
        .nonNulls
        .take(5)
        .toList();
  }
}
