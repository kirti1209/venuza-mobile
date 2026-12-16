/// Configurable currency model for market demos and API-driven codes.
class CurrencyConfig {
  const CurrencyConfig({
    required this.code,
    required this.symbol,
    required this.locale,
    this.exchangeRate = 1.0,
  });

  /// India-market production demo default.
  static const CurrencyConfig inr = CurrencyConfig(
    code: 'INR',
    symbol: '₹',
    locale: 'en_IN',
  );

  final String code;
  final String symbol;
  final String locale;
  final double exchangeRate;

  CurrencyConfig copyWith({
    String? code,
    String? symbol,
    String? locale,
    double? exchangeRate,
  }) {
    return CurrencyConfig(
      code: code ?? this.code,
      symbol: symbol ?? this.symbol,
      locale: locale ?? this.locale,
      exchangeRate: exchangeRate ?? this.exchangeRate,
    );
  }
}
