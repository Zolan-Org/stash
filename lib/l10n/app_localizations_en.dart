// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get tagline => 'Keep what you mean to keep';

  @override
  String get safeToSpendToday => 'SAFE TO SPEND TODAY';

  @override
  String overThisMonth(String amount) {
    return 'Over this month by $amount';
  }

  @override
  String stillToSpend(String when, String amount) {
    return '$when · $amount still to spend';
  }

  @override
  String daysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String spentOf(String spent, String spendable) {
    return '$spent spent of $spendable';
  }

  @override
  String get monthBucketsUsed => 'Must spend and wants are used up';

  @override
  String leftForNeeds(String amount) {
    return '$amount left for must-spend and wants';
  }

  @override
  String get thisPayday => 'This payday';

  @override
  String get recent => 'Recent';

  @override
  String get emptyExpensesTitle => 'No spending logged yet';

  @override
  String get emptyExpensesBody =>
      'Add an expense from the Spend tab. It takes a few seconds.';

  @override
  String get navHome => 'Home';

  @override
  String get navPlan => 'Plan';

  @override
  String get navSpend => 'Spend';

  @override
  String get navBills => 'Bills';

  @override
  String get paydaySplit => 'Payday split';

  @override
  String get paydaySplitSubtitle =>
      'Divide take-home pay before spending starts.';

  @override
  String get monthlyIncome => 'Monthly income';

  @override
  String get takeHomeHint => 'Take-home pay';

  @override
  String get preset => 'Preset';

  @override
  String get presetStarting => 'Starting out';

  @override
  String get presetDebt => 'Paying debt';

  @override
  String get presetBuilding => 'Building savings';

  @override
  String get presetCustom => 'Custom';

  @override
  String get statusStarting =>
      'No cushion yet. Emergency stays at 15% until you have a month of must-pay bills.';

  @override
  String get statusDebt =>
      'A cushion is started. Extra debt payments stay at least as large as savings.';

  @override
  String get statusBuilding =>
      'Debt is clear. That share has moved into savings.';

  @override
  String get statusCustom => 'Custom split. These five parts add up to 100%.';

  @override
  String get shares => 'Shares';

  @override
  String get safeToSpendNote =>
      'Safe to spend is must spend plus wants. The rest leaves your spending balance on payday.';

  @override
  String get bucketMustSpend => 'Must spend';

  @override
  String get bucketWants => 'Wants';

  @override
  String get bucketEmergency => 'Emergency';

  @override
  String get bucketDebt => 'Debt';

  @override
  String get bucketSavings => 'Savings';

  @override
  String get detailMustSpend => 'Rent, food, transport, bills';

  @override
  String get detailWants => 'Eating out, shopping, fun';

  @override
  String get detailEmergency => 'Cash you do not touch';

  @override
  String get detailDebt => 'Extra, above the minimum';

  @override
  String get detailSavings => 'Goals you are keeping';

  @override
  String get spending => 'Spending';

  @override
  String get nothingLogged =>
      'Nothing logged this month. Tap Add and enter the amount, then a category.';

  @override
  String get add => 'Add';

  @override
  String get expenseRemoved => 'Expense removed';

  @override
  String get undo => 'Undo';

  @override
  String get addExpense => 'Add expense';

  @override
  String get amount => 'Amount';

  @override
  String get noteOptional => 'Note, optional';

  @override
  String get saveExpense => 'Save expense';

  @override
  String get bills => 'Bills';

  @override
  String get billsSubtitle => 'Money that has to leave before you spend.';

  @override
  String get emptyBills =>
      'Add rent, phone, and loan payments so a due date does not surprise you.';

  @override
  String billRemoved(String name) {
    return '$name removed';
  }

  @override
  String get addBill => 'Add bill';

  @override
  String get billNameHint => 'Rent, phone, loan';

  @override
  String get dueDay => 'Due day';

  @override
  String get saveBill => 'Save bill';

  @override
  String get dueToday => 'Due today';

  @override
  String get dueTomorrow => 'Due tomorrow';

  @override
  String dueInDays(int days) {
    return 'Due in $days days';
  }

  @override
  String dueOnDay(String day) {
    return 'Due on the $day';
  }

  @override
  String get soon => 'Soon';

  @override
  String get catFood => 'Food';

  @override
  String get catTransport => 'Transport';

  @override
  String get catBills => 'Bills';

  @override
  String get catShopping => 'Shopping';

  @override
  String get catHealth => 'Health';

  @override
  String get catFun => 'Fun';

  @override
  String get catOther => 'Other';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get currency => 'Currency';

  @override
  String get english => 'English';

  @override
  String get myanmar => 'မြန်မာ';

  @override
  String get monthJanuary => 'January';

  @override
  String get monthFebruary => 'February';

  @override
  String get monthMarch => 'March';

  @override
  String get monthApril => 'April';

  @override
  String get monthMay => 'May';

  @override
  String get monthJune => 'June';

  @override
  String get monthJuly => 'July';

  @override
  String get monthAugust => 'August';

  @override
  String get monthSeptember => 'September';

  @override
  String get monthOctober => 'October';

  @override
  String get monthNovember => 'November';

  @override
  String get monthDecember => 'December';

  @override
  String get shortJanuary => 'Jan';

  @override
  String get shortFebruary => 'Feb';

  @override
  String get shortMarch => 'Mar';

  @override
  String get shortApril => 'Apr';

  @override
  String get shortMay => 'May';

  @override
  String get shortJune => 'Jun';

  @override
  String get shortJuly => 'Jul';

  @override
  String get shortAugust => 'Aug';

  @override
  String get shortSeptember => 'Sep';

  @override
  String get shortOctober => 'Oct';

  @override
  String get shortNovember => 'Nov';

  @override
  String get shortDecember => 'Dec';
}
