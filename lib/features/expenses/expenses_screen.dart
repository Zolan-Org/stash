import 'package:flutter/material.dart';
import 'package:stash/core/constants/spend_categories.dart';
import 'package:stash/core/format/date_format.dart';
import 'package:stash/core/l10n/app_copy.dart';
import 'package:stash/core/theme/app_colors.dart';
import 'package:stash/data/models/expense.dart';
import 'package:stash/features/expenses/add_expense_sheet.dart';
import 'package:stash/features/settings/settings_sheet.dart';
import 'package:stash/l10n/app_localizations.dart';
import 'package:stash/shared/widgets/stash_scope.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StashScope.of(context);
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    final monthExpenses = [...store.expensesInMonth(now)]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final spent = store.spentInMonth(now);

    return Scaffold(
      backgroundColor: AppColors.paper,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.green,
        foregroundColor: Colors.white,
        onPressed: () {
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (context) => AddExpenseSheet(store: store),
          );
        },
        icon: const Icon(Icons.add),
        label: Text(l10n.add),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(20, MediaQuery.paddingOf(context).top + 8, 20, 96),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.spending,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
              ),
              const SettingsButton(),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${formatMonth(l10n, now)} · ${store.money(spent)}',
            style: const TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 16),
          if (monthExpenses.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Text(
                  l10n.nothingLogged,
                  style: const TextStyle(color: AppColors.muted, height: 1.4),
                ),
              ),
            )
          else
            Card(
              child: Column(
                children: [
                  for (var i = 0; i < monthExpenses.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    _ExpenseTile(expense: monthExpenses[i]),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ExpenseTile extends StatelessWidget {
  const _ExpenseTile({required this.expense});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    final store = StashScope.of(context);
    final l10n = AppLocalizations.of(context);
    final category = categoryByName(expense.category);
    return Dismissible(
      key: ValueKey(expense.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: AppColors.clay,
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      onDismissed: (_) {
        store.removeExpense(expense.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.expenseRemoved),
            action: SnackBarAction(
              label: l10n.undo,
              onPressed: () => store.restoreExpense(expense),
            ),
          ),
        );
      },
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.greenSoft,
          foregroundColor: AppColors.green,
          child: Icon(category.icon),
        ),
        title: Text(
          expense.note.isEmpty ? l10n.categoryLabel(expense.category) : expense.note,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${l10n.categoryLabel(expense.category)} · ${formatShortDate(l10n, expense.createdAt)}',
        ),
        trailing: Text(
          store.money(expense.amount),
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
