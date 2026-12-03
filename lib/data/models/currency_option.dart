class CurrencyOption {
  const CurrencyOption({
    required this.code,
    required this.flag,
    required this.symbol,
    required this.nameEn,
    required this.nameMy,
  });

  final String code;
  final String flag;
  final String symbol;
  final String nameEn;
  final String nameMy;

  String nameFor(String languageCode) {
    if (languageCode == 'my') {
      return nameMy;
    }
    return nameEn;
  }
}

const currencies = [
  CurrencyOption(
    code: 'MMK',
    flag: '🇲🇲',
    symbol: 'Ks ',
    nameEn: 'Myanmar Kyat',
    nameMy: 'မြန်မာကျပ်',
  ),
  CurrencyOption(
    code: 'USD',
    flag: '🇺🇸',
    symbol: '\$',
    nameEn: 'US Dollar',
    nameMy: 'အမေရိကန် ဒေါ်လာ',
  ),
  CurrencyOption(
    code: 'EUR',
    flag: '🇪🇺',
    symbol: '€',
    nameEn: 'Euro',
    nameMy: 'ယူရို',
  ),
  CurrencyOption(
    code: 'GBP',
    flag: '🇬🇧',
    symbol: '£',
    nameEn: 'British Pound',
    nameMy: 'ဗြိတိသျှ ပေါင်',
  ),
  CurrencyOption(
    code: 'THB',
    flag: '🇹🇭',
    symbol: '฿',
    nameEn: 'Thai Baht',
    nameMy: 'ထိုင်းဘတ်',
  ),
  CurrencyOption(
    code: 'SGD',
    flag: '🇸🇬',
    symbol: 'S\$',
    nameEn: 'Singapore Dollar',
    nameMy: 'စင်ကာပူ ဒေါ်လာ',
  ),
  CurrencyOption(
    code: 'MYR',
    flag: '🇲🇾',
    symbol: 'RM ',
    nameEn: 'Malaysian Ringgit',
    nameMy: 'မလေးရှား ရင်းဂစ်',
  ),
  CurrencyOption(
    code: 'CNY',
    flag: '🇨🇳',
    symbol: '¥',
    nameEn: 'Chinese Yuan',
    nameMy: 'တရုတ် ယွမ်',
  ),
  CurrencyOption(
    code: 'JPY',
    flag: '🇯🇵',
    symbol: '¥',
    nameEn: 'Japanese Yen',
    nameMy: 'ဂျပန် ယန်း',
  ),
  CurrencyOption(
    code: 'KRW',
    flag: '🇰🇷',
    symbol: '₩',
    nameEn: 'Korean Won',
    nameMy: 'ကိုရီးယား ဝမ်',
  ),
  CurrencyOption(
    code: 'INR',
    flag: '🇮🇳',
    symbol: '₹',
    nameEn: 'Indian Rupee',
    nameMy: 'အိန္ဒိယ ရူပီး',
  ),
  CurrencyOption(
    code: 'AUD',
    flag: '🇦🇺',
    symbol: 'A\$',
    nameEn: 'Australian Dollar',
    nameMy: 'ဩစတြေးလျ ဒေါ်လာ',
  ),
  CurrencyOption(
    code: 'CAD',
    flag: '🇨🇦',
    symbol: 'C\$',
    nameEn: 'Canadian Dollar',
    nameMy: 'ကနေဒါ ဒေါ်လာ',
  ),
  CurrencyOption(
    code: 'HKD',
    flag: '🇭🇰',
    symbol: 'HK\$',
    nameEn: 'Hong Kong Dollar',
    nameMy: 'ဟောင်ကောင် ဒေါ်လာ',
  ),
  CurrencyOption(
    code: 'VND',
    flag: '🇻🇳',
    symbol: '₫',
    nameEn: 'Vietnamese Dong',
    nameMy: 'ဗီယက်နမ် ဒေါင်',
  ),
  CurrencyOption(
    code: 'LAK',
    flag: '🇱🇦',
    symbol: '₭',
    nameEn: 'Lao Kip',
    nameMy: 'လာအို ကစ်',
  ),
  CurrencyOption(
    code: 'BDT',
    flag: '🇧🇩',
    symbol: '৳',
    nameEn: 'Bangladeshi Taka',
    nameMy: 'ဘင်္ဂလားဒေ့ရှ် တာကာ',
  ),
  CurrencyOption(
    code: 'IDR',
    flag: '🇮🇩',
    symbol: 'Rp ',
    nameEn: 'Indonesian Rupiah',
    nameMy: 'အင်ဒိုနီးရှား ရူပီးယား',
  ),
  CurrencyOption(
    code: 'PHP',
    flag: '🇵🇭',
    symbol: '₱',
    nameEn: 'Philippine Peso',
    nameMy: 'ဖိလစ်ပိုင် ပီဆို',
  ),
  CurrencyOption(
    code: 'CHF',
    flag: '🇨🇭',
    symbol: 'CHF ',
    nameEn: 'Swiss Franc',
    nameMy: 'ဆွစ် ဖရန့်',
  ),
  CurrencyOption(
    code: 'AED',
    flag: '🇦🇪',
    symbol: 'AED ',
    nameEn: 'UAE Dirham',
    nameMy: 'ယူအေအီး ဒါဟမ်',
  ),
];

CurrencyOption currencyByCode(String code) {
  for (final currency in currencies) {
    if (currency.code == code) {
      return currency;
    }
  }
  return currencies.first;
}
