import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stash/data/models/currency_option.dart';
import 'package:stash/core/format/date_format.dart';
import 'package:stash/data/models/bill.dart';
import 'package:stash/data/models/bucket.dart';
import 'package:stash/data/models/expense.dart';
import 'package:stash/data/models/money_plan.dart';
import 'package:stash/core/format/money_format.dart';
import 'package:stash/data/plan_math.dart';

class StashStore extends ChangeNotifier {
  static const _storageKey = 'stash.state.v1';

  MoneyPlan plan = MoneyPlan.initial();
  List<Expense> expenses = [];
  List<Bill> bills = [];
  Locale locale = const Locale('en');
  String currencyCode = 'MMK';

  CurrencyOption get currency => currencyByCode(currencyCode);

  String money(int value) => formatMoney(value, currency);

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null) {
      return;
    }
    final json = jsonDecode(raw) as Map<String, dynamic>;
    plan = MoneyPlan.fromJson(json['plan'] as Map<String, dynamic>);
    expenses = [
      for (final item in json['expenses'] as List<dynamic>)
        Expense.fromJson(item as Map<String, dynamic>),
    ];
    bills = [
      for (final item in json['bills'] as List<dynamic>)
        Bill.fromJson(item as Map<String, dynamic>),
    ];
    final language = json['locale'] as String? ?? 'en';
    locale = Locale(language == 'my' ? 'my' : 'en');
    currencyCode = currencyByCode(json['currency'] as String? ?? 'MMK').code;
    notifyListeners();
  }

  void setLocale(Locale value) {
    locale = Locale(value.languageCode == 'my' ? 'my' : 'en');
    _persist();
  }

  void setCurrency(String code) {
    currencyCode = currencyByCode(code).code;
    _persist();
  }

  Map<Bucket, int> get bucketAmounts => plan.amounts;

  int get spendableAmount =>
      bucketAmounts[Bucket.mustSpend]! + bucketAmounts[Bucket.wants]!;

  List<Expense> expensesInMonth(DateTime now) {
    return [
      for (final expense in expenses)
        if (expense.createdAt.year == now.year &&
            expense.createdAt.month == now.month)
          expense,
    ];
  }

  int spentInMonth(DateTime now) {
    return expensesInMonth(now).fold(0, (sum, expense) => sum + expense.amount);
  }

  int remainingInMonth(DateTime now) => spendableAmount - spentInMonth(now);

  int safeToday(DateTime now) {
    return safeToSpendToday(
      remaining: remainingInMonth(now),
      daysLeft: daysLeftInMonth(now),
    );
  }

  List<Expense> get recentExpenses {
    final sorted = [...expenses]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    if (sorted.length <= 4) {
      return sorted;
    }
    return sorted.sublist(0, 4);
  }

  void setIncome(int income) {
    plan = plan.copyWith(income: income < 0 ? 0 : income);
    _persist();
  }

  void applyPreset(PlanPreset preset) {
    plan = presetPlan(preset, income: plan.income);
    _persist();
  }

  void setBucket(Bucket bucket, int percent) {
    plan = rebalance(plan, bucket, percent);
    _persist();
  }

  void addExpense({
    required int amount,
    required String category,
    required String note,
  }) {
    expenses = [
      Expense(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        amount: amount,
        category: category,
        note: note.trim(),
        createdAt: DateTime.now(),
      ),
      ...expenses,
    ];
    _persist();
  }

  void removeExpense(String id) {
    expenses = [
      for (final expense in expenses)
        if (expense.id != id) expense,
    ];
    _persist();
  }

  void restoreExpense(Expense expense) {
    expenses = [expense, ...expenses];
    _persist();
  }

  void addBill({
    required String name,
    required int amount,
    required int dueDay,
  }) {
    bills = [
      ...bills,
      Bill(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: name.trim(),
        amount: amount,
        dueDay: dueDay.clamp(1, 31),
      ),
    ];
    _persist();
  }

  void removeBill(String id) {
    bills = [
      for (final bill in bills)
        if (bill.id != id) bill,
    ];
    _persist();
  }

  void restoreBill(Bill bill) {
    bills = [...bills, bill];
    _persist();
  }

  Future<void> _persist() async {
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _storageKey,
      jsonEncode({
        'plan': plan.toJson(),
        'expenses': [for (final expense in expenses) expense.toJson()],
        'bills': [for (final bill in bills) bill.toJson()],
        'locale': locale.languageCode,
        'currency': currencyCode,
      }),
    );
  }
}
