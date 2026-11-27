import 'package:flutter_test/flutter_test.dart';
import 'package:stash/data/models/bucket.dart';
import 'package:stash/data/models/money_plan.dart';
import 'package:stash/data/plan_math.dart';

void main() {
  test('starting preset keeps a 15 percent emergency share', () {
    final plan = presetPlan(PlanPreset.starting, income: 1000000);
    expect(plan.totalPercent, 100);
    expect(plan.emergency, 15);
    expect(plan.amounts[Bucket.mustSpend], 550000);
    expect(plan.amounts[Bucket.wants], 100000);
    expect(
      plan.amounts.values.reduce((sum, value) => sum + value),
      1000000,
    );
  });

  test('raising savings shrinks wants first and stays at 100', () {
    final plan = rebalance(MoneyPlan.initial(), Bucket.savings, 30);
    expect(plan.totalPercent, 100);
    expect(plan.savings, 30);
    expect(plan.wants, 0);
    expect(plan.emergency, 0);
    expect(plan.preset, PlanPreset.custom);
  });

  test('lowering must spend gives the spare share to wants', () {
    final plan = rebalance(MoneyPlan.initial(), Bucket.mustSpend, 10);
    expect(plan.mustSpend, 10);
    expect(plan.wants, 55);
    expect(plan.totalPercent, 100);
  });

  test('safe to spend is the leftover divided by days left', () {
    expect(safeToSpendToday(remaining: 650000, daysLeft: 4), 162500);
    expect(safeToSpendToday(remaining: -2000, daysLeft: 4), 0);
    expect(safeToSpendToday(remaining: 100, daysLeft: 0), 0);
  });
}
