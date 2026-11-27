import 'package:stash/data/models/bucket.dart';

class MoneyPlan {
  const MoneyPlan({
    required this.income,
    required this.preset,
    required this.mustSpend,
    required this.wants,
    required this.emergency,
    required this.debt,
    required this.savings,
  });

  final int income;
  final PlanPreset preset;
  final int mustSpend;
  final int wants;
  final int emergency;
  final int debt;
  final int savings;

  factory MoneyPlan.initial() {
    return const MoneyPlan(
      income: 1000000,
      preset: PlanPreset.starting,
      mustSpend: 55,
      wants: 10,
      emergency: 15,
      debt: 15,
      savings: 5,
    );
  }

  int percentOf(Bucket bucket) {
    return switch (bucket) {
      Bucket.mustSpend => mustSpend,
      Bucket.wants => wants,
      Bucket.emergency => emergency,
      Bucket.debt => debt,
      Bucket.savings => savings,
    };
  }

  int get totalPercent => mustSpend + wants + emergency + debt + savings;

  Map<Bucket, int> get amounts {
    final floored = <Bucket, int>{};
    var used = 0;
    for (final bucket in Bucket.values) {
      final value = (income * percentOf(bucket) / 100).floor();
      floored[bucket] = value;
      used += value;
    }
    floored[Bucket.mustSpend] = floored[Bucket.mustSpend]! + (income - used);
    return floored;
  }

  MoneyPlan copyWith({
    int? income,
    PlanPreset? preset,
    int? mustSpend,
    int? wants,
    int? emergency,
    int? debt,
    int? savings,
  }) {
    return MoneyPlan(
      income: income ?? this.income,
      preset: preset ?? this.preset,
      mustSpend: mustSpend ?? this.mustSpend,
      wants: wants ?? this.wants,
      emergency: emergency ?? this.emergency,
      debt: debt ?? this.debt,
      savings: savings ?? this.savings,
    );
  }

  Map<String, Object> toJson() {
    return {
      'income': income,
      'preset': preset.name,
      'mustSpend': mustSpend,
      'wants': wants,
      'emergency': emergency,
      'debt': debt,
      'savings': savings,
    };
  }

  factory MoneyPlan.fromJson(Map<String, dynamic> json) {
    return MoneyPlan(
      income: json['income'] as int,
      preset: PlanPreset.values.byName(json['preset'] as String),
      mustSpend: json['mustSpend'] as int,
      wants: json['wants'] as int,
      emergency: json['emergency'] as int,
      debt: json['debt'] as int,
      savings: json['savings'] as int,
    );
  }
}
