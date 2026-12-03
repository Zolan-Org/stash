import 'package:stash/data/models/currency_option.dart';

String formatGrouped(int value) {
  final digits = value.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) {
      buffer.write(',');
    }
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

String formatMoney(int value, CurrencyOption currency) {
  final grouped = formatGrouped(value.abs());
  final body = '${currency.symbol}$grouped';
  if (value < 0) {
    return '-$body';
  }
  return body;
}

int? parseMoney(String text) {
  final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
  if (digits.isEmpty) {
    return null;
  }
  return int.tryParse(digits);
}
