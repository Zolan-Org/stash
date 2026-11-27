import 'package:flutter/material.dart';
import 'package:stash/core/format/date_format.dart';
import 'package:stash/core/format/money_format.dart';
import 'package:stash/core/theme/app_colors.dart';
import 'package:stash/data/models/bill.dart';
import 'package:stash/features/bills/add_bill_sheet.dart';
import 'package:stash/shared/widgets/stash_scope.dart';

class BillsScreen extends StatelessWidget {
  const BillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StashScope.of(context);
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
        label: const Text('Add'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 96),
        children: [
          Text(
            'Bills',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Money that has to leave before you spend.',
            style: TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 16),
          if (bills.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text(
                  'Add rent, phone, and loan payments so a due date does not surprise you.',
                  style: TextStyle(color: AppColors.muted, height: 1.4),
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
            content: Text('${bill.name} removed'),
            action: SnackBarAction(
              label: 'Undo',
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
        subtitle: Text(dueLabel(bill.dueDay, now)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              formatMoney(bill.amount),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            if (soon)
              const Text(
                'Soon',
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
