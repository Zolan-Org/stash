import 'package:flutter/material.dart';
import 'package:stash/core/format/date_format.dart';
import 'package:stash/core/theme/app_colors.dart';
import 'package:stash/data/models/bill.dart';
import 'package:stash/features/bills/add_bill_sheet.dart';
import 'package:stash/features/settings/settings_sheet.dart';
import 'package:stash/l10n/app_localizations.dart';
import 'package:stash/shared/widgets/stash_scope.dart';

class BillsScreen extends StatelessWidget {
  const BillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StashScope.of(context);
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    final bills = [...store.bills]
      ..sort(
        (a, b) => daysUntilDue(a.dueDay, now).compareTo(daysUntilDue(b.dueDay, now)),
      );

    return Scaffold(
      backgroundColor: AppColors.paper,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.green,
        foregroundColor: Colors.white,
        onPressed: () {
          showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (context) => AddBillSheet(store: store),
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
                  l10n.bills,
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
            l10n.billsSubtitle,
            style: const TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 16),
          if (bills.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Text(
                  l10n.emptyBills,
                  style: const TextStyle(color: AppColors.muted, height: 1.4),
                ),
              ),
            )
          else
            Card(
              child: Column(
                children: [
                  for (var i = 0; i < bills.length; i++) ...[
                    if (i > 0) const Divider(height: 1),
                    _BillTile(bill: bills[i], now: now),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _BillTile extends StatelessWidget {
  const _BillTile({required this.bill, required this.now});

  final Bill bill;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final store = StashScope.of(context);
    final l10n = AppLocalizations.of(context);
    final days = daysUntilDue(bill.dueDay, now);
    final soon = days <= 5;
    return Dismissible(
      key: ValueKey(bill.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: AppColors.clay,
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      onDismissed: (_) {
        store.removeBill(bill.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.billRemoved(bill.name)),
            action: SnackBarAction(
              label: l10n.undo,
              onPressed: () => store.restoreBill(bill),
            ),
          ),
        );
      },
      child: ListTile(
        title: Text(
          bill.name,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(dueLabel(l10n, bill.dueDay, now)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              store.money(bill.amount),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            if (soon)
              Text(
                l10n.soon,
                style: TextStyle(
                  color: AppColors.goldDeep,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
