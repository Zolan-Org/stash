import 'package:flutter/material.dart';

class SpendCategory {
  const SpendCategory(this.name, this.icon);

  final String name;
  final IconData icon;
}

const spendCategories = [
  SpendCategory('Food', Icons.restaurant_outlined),
  SpendCategory('Transport', Icons.directions_bus_outlined),
  SpendCategory('Bills', Icons.receipt_long_outlined),
  SpendCategory('Shopping', Icons.shopping_bag_outlined),
  SpendCategory('Health', Icons.favorite_outline),
  SpendCategory('Fun', Icons.celebration_outlined),
  SpendCategory('Other', Icons.more_horiz),
];

SpendCategory categoryByName(String name) {
  for (final category in spendCategories) {
    if (category.name == name) {
      return category;
    }
  }
  return spendCategories.last;
}
