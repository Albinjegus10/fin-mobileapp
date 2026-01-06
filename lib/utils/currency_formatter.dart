import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final _formatter = NumberFormat.currency(
    locale: 'hi_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  static String format(double amount) {
    return _formatter.format(amount.abs());
  }

  static String formatWithSign(double amount) {
    final sign = amount >= 0 ? '+' : '';
    return '$sign${_formatter.format(amount.abs())}';
  }
}