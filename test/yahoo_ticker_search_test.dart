import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:stock_compare/services/yahoo_ticker_search.dart';

void main() {
  test('company name search returns chartable tickers, not futures', () async {
    final httpClient = MockClient((request) async {
      expect(request.url.queryParameters['q'], 'intel');
      return http.Response(
        jsonEncode({
          'quotes': [
            {
              'symbol': 'INTC',
              'quoteType': 'EQUITY',
              'shortname': 'Intel Corporation',
              'longname': 'Intel Corporation',
            },
            {
              'symbol': 'SINTC=F',
              'quoteType': 'FUTURE',
              'shortname': 'Intel Corp Stock Futures',
            },
            {'symbol': 'AIQ', 'quoteType': 'ETF', 'shortname': 'Global X AI'},
          ],
        }),
        200,
      );
    });

    final matches = await YahooTickerSearch(
      httpClient: httpClient,
    ).matchesFor('intel');

    expect(matches.map((match) => match.symbol), ['INTC', 'AIQ']);
    expect(matches.first.chipLabel, 'INTC · Intel Corporation');
  });
}
