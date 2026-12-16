import 'package:intl/intl.dart';

import 'currency_config.dart';

/// Formats monetary amounts using [CurrencyConfig].
abstract final class CurrencyFormatter {
  static String format(
    num amount, {
    CurrencyConfig config = CurrencyConfig.inr,
    int? decimalDigits,
  }) {
    final format = NumberFormat.currency(
      locale: config.locale,
      name: config.code,
      symbol: config.symbol,
      decimalDigits: decimalDigits ?? 0,
    );
    return format.format(amount);
  }
}
