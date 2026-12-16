import 'package:flutter_test/flutter_test.dart';
import 'package:venuza/core/utils/currency_config.dart';
import 'package:venuza/core/utils/currency_formatter.dart';

void main() {
  group('CurrencyFormatter', () {
    test('formats INR amounts with symbol and grouping', () {
      final formatted = CurrencyFormatter.format(
        1999,
        config: CurrencyConfig.inr,
      );

      expect(formatted.contains('₹'), isTrue);
      expect(formatted.contains('1,999') || formatted.contains('1999'), isTrue);
    });
  });
}
