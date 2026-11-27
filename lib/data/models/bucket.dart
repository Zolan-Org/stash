enum Bucket {
  mustSpend,
  wants,
  emergency,
  debt,
  savings;

  String get label => switch (this) {
    Bucket.mustSpend => 'Must spend',
    Bucket.wants => 'Wants',
    Bucket.emergency => 'Emergency',
    Bucket.debt => 'Debt',
    Bucket.savings => 'Savings',
  };

  String get detail => switch (this) {
    Bucket.mustSpend => 'Rent, food, transport, bills',
    Bucket.wants => 'Eating out, shopping, fun',
    Bucket.emergency => 'Cash you do not touch',
    Bucket.debt => 'Extra, above the minimum',
    Bucket.savings => 'Goals you are keeping',
  };
}

enum PlanPreset {
  starting,
  debt,
  building,
  custom;

  String get label => switch (this) {
    PlanPreset.starting => 'Starting out',
    PlanPreset.debt => 'Paying debt',
    PlanPreset.building => 'Building savings',
    PlanPreset.custom => 'Custom',
  };
}
