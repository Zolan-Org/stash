import 'package:flutter_test/flutter_test.dart';
import 'package:stash/core/format/money_format.dart';
import 'package:stash/data/models/currency_option.dart';

void main() {
  test('money uses the selected currency symbol', () {
    expect(formatMoney(1500, currencyByCode('MMK')), 'Ks 1,500');
    expect(formatMoney(1500, currencyByCode('USD')), '\$1,500');
    expect(formatMoney(-20, currencyByCode('THB')), '-฿20');
  });

  test('unknown currency codes fall back to the kyat', () {
    expect(currencyByCode('NOPE').code, 'MMK');
    expect(currencies.map((currency) => currency.flag).toSet().length, currencies.length);
  });
}
