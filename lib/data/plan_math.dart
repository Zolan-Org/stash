import 'package:stash/data/models/bucket.dart';
import 'package:stash/data/models/money_plan.dart';

MoneyPlan presetPlan(PlanPreset preset, {required int income}) {
  final (int mustSpend, int wants, int emergency, int debt, int savings) =
      switch (preset) {
        PlanPreset.starting => (55, 10, 15, 15, 5),
        PlanPreset.debt => (50, 15, 10, 15, 10),
        PlanPreset.building => (50, 20, 5, 0, 25),
        PlanPreset.custom => (50, 20, 10, 0, 20),
      };
  return MoneyPlan(
    income: income,
    preset: preset,
    mustSpend: mustSpend,
    wants: wants,
    emergency: emergency,
    debt: debt,
    savings: savings,
  );
}

MoneyPlan rebalance(MoneyPlan current, Bucket edited, int raw) {
  final next = raw.clamp(0, 100);
  final values = {
    Bucket.mustSpend: current.mustSpend,
    Bucket.wants: current.wants,
    Bucket.emergency: current.emergency,
    Bucket.debt: current.debt,
    Bucket.savings: current.savings,
  };
  values[edited] = next;
  var overflow = values.values.reduce((sum, value) => sum + value) - 100;
  const order = [
    Bucket.wants,
    Bucket.savings,
    Bucket.emergency,
    Bucket.debt,
    Bucket.mustSpend,
  ];
  if (overflow > 0) {
    for (final bucket in order) {
      if (bucket == edited || overflow == 0) {
        continue;
      }
      final available = values[bucket]!;
      final take = overflow < available ? overflow : available;
      values[bucket] = available - take;
      overflow -= take;
    }
  } else if (overflow < 0) {
    var need = -overflow;
    for (final bucket in order) {
      if (bucket == edited || need == 0) {
        continue;
      }
      final room = 100 - values[bucket]!;
      final give = need < room ? need : room;
      values[bucket] = values[bucket]! + give;
      need -= give;
    }
  }
  return MoneyPlan(
    income: current.income,
    preset: PlanPreset.custom,
    mustSpend: values[Bucket.mustSpend]!,
    wants: values[Bucket.wants]!,
    emergency: values[Bucket.emergency]!,
    debt: values[Bucket.debt]!,
    savings: values[Bucket.savings]!,
  );
}

int safeToSpendToday({required int remaining, required int daysLeft}) {
  if (remaining <= 0 || daysLeft <= 0) {
    return 0;
  }
  return remaining ~/ daysLeft;
}

String planStatus(MoneyPlan plan) {
  return switch (plan.preset) {
    PlanPreset.starting =>
      'No cushion yet. Emergency stays at 15% until you have a month of must-pay bills.',
    PlanPreset.debt =>
      'A cushion is started. Extra debt payments stay at least as large as savings.',
    PlanPreset.building =>
      'Debt is clear. That share has moved into savings.',
    PlanPreset.custom => 'Custom split. These five parts add up to 100%.',
  };
}
