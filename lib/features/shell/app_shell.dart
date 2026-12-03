import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stash/features/bills/bills_screen.dart';
import 'package:stash/features/expenses/expenses_screen.dart';
import 'package:stash/features/home/home_screen.dart';
import 'package:stash/features/plan/plan_screen.dart';
import 'package:stash/l10n/app_localizations.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  static const _screens = [
    HomeScreen(),
    PlanScreen(),
    ExpensesScreen(),
    BillsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final overlay = _index == 0
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlay.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        body: IndexedStack(index: _index, children: _screens),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (index) => setState(() => _index = index),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: AppLocalizations.of(context).navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.pie_chart_outline),
              selectedIcon: const Icon(Icons.pie_chart),
              label: AppLocalizations.of(context).navPlan,
            ),
            NavigationDestination(
              icon: const Icon(Icons.receipt_long_outlined),
              selectedIcon: const Icon(Icons.receipt_long),
              label: AppLocalizations.of(context).navSpend,
            ),
            NavigationDestination(
              icon: const Icon(Icons.event_outlined),
              selectedIcon: const Icon(Icons.event),
              label: AppLocalizations.of(context).navBills,
            ),
          ],
        ),
      ),
    );
  }
}
