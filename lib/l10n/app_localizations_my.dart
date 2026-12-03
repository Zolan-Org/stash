// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Burmese (`my`).
class AppLocalizationsMy extends AppLocalizations {
  AppLocalizationsMy([String locale = 'my']) : super(locale);

  @override
  String get tagline => 'သိမ်းထားချင်တဲ့ငွေကို သိမ်းထားပါ';

  @override
  String get safeToSpendToday => 'ယနေ့ သုံးနိုင်သော ပမာဏ';

  @override
  String overThisMonth(String amount) {
    return 'ဒီလအတွက် $amount ပိုသုံးထားသည်';
  }

  @override
  String stillToSpend(String when, String amount) {
    return '$when · သုံးရန် $amount ကျန်သည်';
  }

  @override
  String daysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ရက် ကျန်သည်',
    );
    return '$_temp0';
  }

  @override
  String spentOf(String spent, String spendable) {
    return '$spendable အနက် $spent သုံးပြီး';
  }

  @override
  String get monthBucketsUsed =>
      'မဖြစ်မနေသုံးငွေနှင့် အပိုသုံးငွေ ကုန်သွားပါပြီ';

  @override
  String leftForNeeds(String amount) {
    return 'မဖြစ်မနေသုံးငွေနှင့် အပိုသုံးငွေအတွက် $amount ကျန်သည်';
  }

  @override
  String get thisPayday => 'ဒီလစာနေ့';

  @override
  String get recent => 'လတ်တလော';

  @override
  String get emptyExpensesTitle => 'အသုံးစရိတ် မရှိသေးပါ';

  @override
  String get emptyExpensesBody =>
      'အသုံးစာမျက်နှာမှ ထည့်ပါ။ စက္ကန့်အနည်းငယ်သာ ကြာပါသည်။';

  @override
  String get navHome => 'ပင်မ';

  @override
  String get navPlan => 'အစီအစဉ်';

  @override
  String get navSpend => 'အသုံး';

  @override
  String get navBills => 'ဘေလ်';

  @override
  String get paydaySplit => 'လစာနေ့ ခွဲဝေမှု';

  @override
  String get paydaySplitSubtitle => 'မသုံးမီ လစဉ်ဝင်ငွေကို အပိုင်းလိုက် ခွဲပါ။';

  @override
  String get monthlyIncome => 'လစဉ် ဝင်ငွေ';

  @override
  String get takeHomeHint => 'လက်ခံရရှိသည့် လစာ';

  @override
  String get preset => 'ပုံစံ';

  @override
  String get presetStarting => 'စတင်ခြင်း';

  @override
  String get presetDebt => 'အကြွေးဆပ်ခြင်း';

  @override
  String get presetBuilding => 'စုဆောင်းငွေ တည်ဆောက်ခြင်း';

  @override
  String get presetCustom => 'စိတ်ကြိုက်';

  @override
  String get statusStarting =>
      'အရန်ငွေ မရှိသေးပါ။ မဖြစ်မနေပေးရမည့် ဘေလ်တစ်လစာ မပြည့်မချင်း အရေးပေါ်အတွက် ၁၅% ထားပါ။';

  @override
  String get statusDebt =>
      'အရန်ငွေ စတင်ရှိပါပြီ။ အကြွေးပိုဆပ်ငွေကို စုဆောင်းငွေနှင့် အနည်းဆုံး တူအောင် ထားပါ။';

  @override
  String get statusBuilding =>
      'အကြွေးကင်းပါပြီ။ အဲဒီအပိုင်းကို စုဆောင်းငွေထဲ ရွှေ့ထားသည်။';

  @override
  String get statusCustom =>
      'စိတ်ကြိုက် ခွဲဝေမှု။ ငါးပိုင်းပေါင်း ၁၀၀% ဖြစ်သည်။';

  @override
  String get shares => 'အချိုးအစား';

  @override
  String get safeToSpendNote =>
      'သုံးနိုင်သောငွေမှာ မဖြစ်မနေသုံးငွေနှင့် အပိုသုံးငွေ ဖြစ်သည်။ ကျန်ငွေကို လစာနေ့တွင် သုံးငွေထဲမှ ဖယ်ထားသည်။';

  @override
  String get bucketMustSpend => 'မဖြစ်မနေ သုံးရန်';

  @override
  String get bucketWants => 'အပိုသုံး';

  @override
  String get bucketEmergency => 'အရေးပေါ်';

  @override
  String get bucketDebt => 'အကြွေး';

  @override
  String get bucketSavings => 'စုဆောင်းငွေ';

  @override
  String get detailMustSpend => 'အိမ်လခ၊ ထမင်း၊ သွားလာရေး၊ ဘေလ်';

  @override
  String get detailWants => 'အပြင်စား၊ ဈေးဝယ်၊ ပျော်ရွှင်ရေး';

  @override
  String get detailEmergency => 'မထိရသော ငွေသား';

  @override
  String get detailDebt => 'အနည်းဆုံးပေးငွေအပြင် ပိုဆပ်သောငွေ';

  @override
  String get detailSavings => 'သိမ်းထားသော ပန်းတိုင်များ';

  @override
  String get spending => 'အသုံးစရိတ်';

  @override
  String get nothingLogged =>
      'ဒီလ အသုံးစရိတ် မရှိသေးပါ။ ထည့်ရန်ကို နှိပ်ပြီး ပမာဏနှင့် အမျိုးအစား ထည့်ပါ။';

  @override
  String get add => 'ထည့်ရန်';

  @override
  String get expenseRemoved => 'အသုံးစရိတ် ဖယ်ပြီး';

  @override
  String get undo => 'ပြန်ယူ';

  @override
  String get addExpense => 'အသုံးစရိတ် ထည့်ရန်';

  @override
  String get amount => 'ပမာဏ';

  @override
  String get noteOptional => 'မှတ်ချက် (မထည့်လည်းရ)';

  @override
  String get saveExpense => 'သိမ်းမည်';

  @override
  String get bills => 'ဘေလ်များ';

  @override
  String get billsSubtitle => 'မသုံးမီ ထွက်သွားရမည့် ငွေ။';

  @override
  String get emptyBills =>
      'အိမ်လခ၊ ဖုန်းဘေလ်၊ အကြွေးပေးရက်များကို ထည့်ထားပါ။ ရက်ကျမှ မအံ့သြအောင်။';

  @override
  String billRemoved(String name) {
    return '$name ကို ဖယ်ပြီး';
  }

  @override
  String get addBill => 'ဘေလ် ထည့်ရန်';

  @override
  String get billNameHint => 'အိမ်လခ၊ ဖုန်း၊ အကြွေး';

  @override
  String get dueDay => 'ပေးရက်';

  @override
  String get saveBill => 'ဘေလ် သိမ်းမည်';

  @override
  String get dueToday => 'ယနေ့ ပေးရမည်';

  @override
  String get dueTomorrow => 'မနက်ဖြန် ပေးရမည်';

  @override
  String dueInDays(int days) {
    return '$days ရက်အတွင်း ပေးရမည်';
  }

  @override
  String dueOnDay(String day) {
    return '$day ရက်နေ့တွင် ပေးရမည်';
  }

  @override
  String get soon => 'မကြာမီ';

  @override
  String get catFood => 'အစားအသောက်';

  @override
  String get catTransport => 'သွားလာရေး';

  @override
  String get catBills => 'ဘေလ်';

  @override
  String get catShopping => 'ဈေးဝယ်';

  @override
  String get catHealth => 'ကျန်းမာရေး';

  @override
  String get catFun => 'ပျော်ရွှင်ရေး';

  @override
  String get catOther => 'အခြား';

  @override
  String get settings => 'အပြင်အဆင်';

  @override
  String get language => 'ဘာသာစကား';

  @override
  String get currency => 'ငွေကြေး';

  @override
  String get english => 'English';

  @override
  String get myanmar => 'မြန်မာ';

  @override
  String get monthJanuary => 'ဇန်နဝါရီ';

  @override
  String get monthFebruary => 'ဖေဖော်ဝါရီ';

  @override
  String get monthMarch => 'မတ်';

  @override
  String get monthApril => 'ဧပြီ';

  @override
  String get monthMay => 'မေ';

  @override
  String get monthJune => 'ဇွန်';

  @override
  String get monthJuly => 'ဇူလိုင်';

  @override
  String get monthAugust => 'ဩဂုတ်';

  @override
  String get monthSeptember => 'စက်တင်ဘာ';

  @override
  String get monthOctober => 'အောက်တိုဘာ';

  @override
  String get monthNovember => 'နိုဝင်ဘာ';

  @override
  String get monthDecember => 'ဒီဇင်ဘာ';

  @override
  String get shortJanuary => 'ဇန်';

  @override
  String get shortFebruary => 'ဖေ';

  @override
  String get shortMarch => 'မတ်';

  @override
  String get shortApril => 'ဧပြီ';

  @override
  String get shortMay => 'မေ';

  @override
  String get shortJune => 'ဇွန်';

  @override
  String get shortJuly => 'ဇူလိုင်';

  @override
  String get shortAugust => 'ဩ';

  @override
  String get shortSeptember => 'စက်';

  @override
  String get shortOctober => 'အောက်';

  @override
  String get shortNovember => 'နို';

  @override
  String get shortDecember => 'ဒီ';
}
