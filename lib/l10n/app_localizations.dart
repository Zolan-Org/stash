import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_my.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('my'),
  ];

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Keep what you mean to keep'**
  String get tagline;

  /// No description provided for @safeToSpendToday.
  ///
  /// In en, this message translates to:
  /// **'SAFE TO SPEND TODAY'**
  String get safeToSpendToday;

  /// No description provided for @overThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Over this month by {amount}'**
  String overThisMonth(String amount);

  /// No description provided for @stillToSpend.
  ///
  /// In en, this message translates to:
  /// **'{when} · {amount} still to spend'**
  String stillToSpend(String when, String amount);

  /// No description provided for @daysLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day left} other{{count} days left}}'**
  String daysLeft(int count);

  /// No description provided for @spentOf.
  ///
  /// In en, this message translates to:
  /// **'{spent} spent of {spendable}'**
  String spentOf(String spent, String spendable);

  /// No description provided for @monthBucketsUsed.
  ///
  /// In en, this message translates to:
  /// **'Must spend and wants are used up'**
  String get monthBucketsUsed;

  /// No description provided for @leftForNeeds.
  ///
  /// In en, this message translates to:
  /// **'{amount} left for must-spend and wants'**
  String leftForNeeds(String amount);

  /// No description provided for @thisPayday.
  ///
  /// In en, this message translates to:
  /// **'This payday'**
  String get thisPayday;

  /// No description provided for @recent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recent;

  /// No description provided for @emptyExpensesTitle.
  ///
  /// In en, this message translates to:
  /// **'No spending logged yet'**
  String get emptyExpensesTitle;

  /// No description provided for @emptyExpensesBody.
  ///
  /// In en, this message translates to:
  /// **'Add an expense from the Spend tab. It takes a few seconds.'**
  String get emptyExpensesBody;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get navPlan;

  /// No description provided for @navSpend.
  ///
  /// In en, this message translates to:
  /// **'Spend'**
  String get navSpend;

  /// No description provided for @navBills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get navBills;

  /// No description provided for @paydaySplit.
  ///
  /// In en, this message translates to:
  /// **'Payday split'**
  String get paydaySplit;

  /// No description provided for @paydaySplitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Divide take-home pay before spending starts.'**
  String get paydaySplitSubtitle;

  /// No description provided for @monthlyIncome.
  ///
  /// In en, this message translates to:
  /// **'Monthly income'**
  String get monthlyIncome;

  /// No description provided for @takeHomeHint.
  ///
  /// In en, this message translates to:
  /// **'Take-home pay'**
  String get takeHomeHint;

  /// No description provided for @preset.
  ///
  /// In en, this message translates to:
  /// **'Preset'**
  String get preset;

  /// No description provided for @presetStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting out'**
  String get presetStarting;

  /// No description provided for @presetDebt.
  ///
  /// In en, this message translates to:
  /// **'Paying debt'**
  String get presetDebt;

  /// No description provided for @presetBuilding.
  ///
  /// In en, this message translates to:
  /// **'Building savings'**
  String get presetBuilding;

  /// No description provided for @presetCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get presetCustom;

  /// No description provided for @statusStarting.
  ///
  /// In en, this message translates to:
  /// **'No cushion yet. Emergency stays at 15% until you have a month of must-pay bills.'**
  String get statusStarting;

  /// No description provided for @statusDebt.
  ///
  /// In en, this message translates to:
  /// **'A cushion is started. Extra debt payments stay at least as large as savings.'**
  String get statusDebt;

  /// No description provided for @statusBuilding.
  ///
  /// In en, this message translates to:
  /// **'Debt is clear. That share has moved into savings.'**
  String get statusBuilding;

  /// No description provided for @statusCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom split. These five parts add up to 100%.'**
  String get statusCustom;

  /// No description provided for @shares.
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get shares;

  /// No description provided for @safeToSpendNote.
  ///
  /// In en, this message translates to:
  /// **'Safe to spend is must spend plus wants. The rest leaves your spending balance on payday.'**
  String get safeToSpendNote;

  /// No description provided for @bucketMustSpend.
  ///
  /// In en, this message translates to:
  /// **'Must spend'**
  String get bucketMustSpend;

  /// No description provided for @bucketWants.
  ///
  /// In en, this message translates to:
  /// **'Wants'**
  String get bucketWants;

  /// No description provided for @bucketEmergency.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get bucketEmergency;

  /// No description provided for @bucketDebt.
  ///
  /// In en, this message translates to:
  /// **'Debt'**
  String get bucketDebt;

  /// No description provided for @bucketSavings.
  ///
  /// In en, this message translates to:
  /// **'Savings'**
  String get bucketSavings;

  /// No description provided for @detailMustSpend.
  ///
  /// In en, this message translates to:
  /// **'Rent, food, transport, bills'**
  String get detailMustSpend;

  /// No description provided for @detailWants.
  ///
  /// In en, this message translates to:
  /// **'Eating out, shopping, fun'**
  String get detailWants;

  /// No description provided for @detailEmergency.
  ///
  /// In en, this message translates to:
  /// **'Cash you do not touch'**
  String get detailEmergency;

  /// No description provided for @detailDebt.
  ///
  /// In en, this message translates to:
  /// **'Extra, above the minimum'**
  String get detailDebt;

  /// No description provided for @detailSavings.
  ///
  /// In en, this message translates to:
  /// **'Goals you are keeping'**
  String get detailSavings;

  /// No description provided for @spending.
  ///
  /// In en, this message translates to:
  /// **'Spending'**
  String get spending;

  /// No description provided for @nothingLogged.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged this month. Tap Add and enter the amount, then a category.'**
  String get nothingLogged;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @expenseRemoved.
  ///
  /// In en, this message translates to:
  /// **'Expense removed'**
  String get expenseRemoved;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @addExpense.
  ///
  /// In en, this message translates to:
  /// **'Add expense'**
  String get addExpense;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note, optional'**
  String get noteOptional;

  /// No description provided for @saveExpense.
  ///
  /// In en, this message translates to:
  /// **'Save expense'**
  String get saveExpense;

  /// No description provided for @bills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get bills;

  /// No description provided for @billsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Money that has to leave before you spend.'**
  String get billsSubtitle;

  /// No description provided for @emptyBills.
  ///
  /// In en, this message translates to:
  /// **'Add rent, phone, and loan payments so a due date does not surprise you.'**
  String get emptyBills;

  /// No description provided for @billRemoved.
  ///
  /// In en, this message translates to:
  /// **'{name} removed'**
  String billRemoved(String name);

  /// No description provided for @addBill.
  ///
  /// In en, this message translates to:
  /// **'Add bill'**
  String get addBill;

  /// No description provided for @billNameHint.
  ///
  /// In en, this message translates to:
  /// **'Rent, phone, loan'**
  String get billNameHint;

  /// No description provided for @dueDay.
  ///
  /// In en, this message translates to:
  /// **'Due day'**
  String get dueDay;

  /// No description provided for @saveBill.
  ///
  /// In en, this message translates to:
  /// **'Save bill'**
  String get saveBill;

  /// No description provided for @dueToday.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get dueToday;

  /// No description provided for @dueTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Due tomorrow'**
  String get dueTomorrow;

  /// No description provided for @dueInDays.
  ///
  /// In en, this message translates to:
  /// **'Due in {days} days'**
  String dueInDays(int days);

  /// No description provided for @dueOnDay.
  ///
  /// In en, this message translates to:
  /// **'Due on the {day}'**
  String dueOnDay(String day);

  /// No description provided for @soon.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get soon;

  /// No description provided for @catFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get catFood;

  /// No description provided for @catTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get catTransport;

  /// No description provided for @catBills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get catBills;

  /// No description provided for @catShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get catShopping;

  /// No description provided for @catHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get catHealth;

  /// No description provided for @catFun.
  ///
  /// In en, this message translates to:
  /// **'Fun'**
  String get catFun;

  /// No description provided for @catOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get catOther;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @myanmar.
  ///
  /// In en, this message translates to:
  /// **'မြန်မာ'**
  String get myanmar;

  /// No description provided for @monthJanuary.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get monthJanuary;

  /// No description provided for @monthFebruary.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get monthFebruary;

  /// No description provided for @monthMarch.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get monthMarch;

  /// No description provided for @monthApril.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get monthApril;

  /// No description provided for @monthMay.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get monthMay;

  /// No description provided for @monthJune.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get monthJune;

  /// No description provided for @monthJuly.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get monthJuly;

  /// No description provided for @monthAugust.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get monthAugust;

  /// No description provided for @monthSeptember.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get monthSeptember;

  /// No description provided for @monthOctober.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get monthOctober;

  /// No description provided for @monthNovember.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get monthNovember;

  /// No description provided for @monthDecember.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get monthDecember;

  /// No description provided for @shortJanuary.
  ///
  /// In en, this message translates to:
  /// **'Jan'**
  String get shortJanuary;

  /// No description provided for @shortFebruary.
  ///
  /// In en, this message translates to:
  /// **'Feb'**
  String get shortFebruary;

  /// No description provided for @shortMarch.
  ///
  /// In en, this message translates to:
  /// **'Mar'**
  String get shortMarch;

  /// No description provided for @shortApril.
  ///
  /// In en, this message translates to:
  /// **'Apr'**
  String get shortApril;

  /// No description provided for @shortMay.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get shortMay;

  /// No description provided for @shortJune.
  ///
  /// In en, this message translates to:
  /// **'Jun'**
  String get shortJune;

  /// No description provided for @shortJuly.
  ///
  /// In en, this message translates to:
  /// **'Jul'**
  String get shortJuly;

  /// No description provided for @shortAugust.
  ///
  /// In en, this message translates to:
  /// **'Aug'**
  String get shortAugust;

  /// No description provided for @shortSeptember.
  ///
  /// In en, this message translates to:
  /// **'Sep'**
  String get shortSeptember;

  /// No description provided for @shortOctober.
  ///
  /// In en, this message translates to:
  /// **'Oct'**
  String get shortOctober;

  /// No description provided for @shortNovember.
  ///
  /// In en, this message translates to:
  /// **'Nov'**
  String get shortNovember;

  /// No description provided for @shortDecember.
  ///
  /// In en, this message translates to:
  /// **'Dec'**
  String get shortDecember;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'my'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'my':
      return AppLocalizationsMy();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
