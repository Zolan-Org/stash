import 'package:flutter/material.dart';
import 'package:stash/core/constants/spend_categories.dart';
import 'package:stash/core/format/date_format.dart';
import 'package:stash/core/l10n/app_copy.dart';
import 'package:stash/core/theme/app_colors.dart';
import 'package:stash/data/models/bucket.dart';
import 'package:stash/features/settings/settings_sheet.dart';
import 'package:stash/l10n/app_localizations.dart';
import 'package:stash/shared/widgets/section_label.dart';
import 'package:stash/shared/widgets/stash_scope.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StashScope.of(context);
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    final remaining = store.remainingInMonth(now);
    final spendable = store.spendableAmount;
    final spent = store.spentInMonth(now);
    final safe = store.safeToday(now);
    final days = daysLeftInMonth(now);
    final amounts = store.bucketAmounts;
    final recent = store.recentExpenses;

    return Column(
      children: [
        _HomeTop(amount: safe, days: days, remaining: remaining),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            children: [
              _MonthCard(
                spent: spent,
                spendable: spendable,
                month: formatMonth(l10n, now),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      for (final bucket in Bucket.values)
                        _BucketRow(
                          label: l10n.bucketLabel(bucket),
                          percent: store.plan.percentOf(bucket),
                          amount: store.money(amounts[bucket]!),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SectionLabel(l10n.recent),
              const SizedBox(height: 10),
              if (recent.isEmpty)
                _EmptyCard(title: l10n.emptyExpensesTitle)
              else
                Card(
                  child: Column(
                    children: [
                      for (var i = 0; i < recent.length; i++) ...[
                        if (i > 0) const Divider(height: 1),
                        ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppColors.greenSoft,
                            foregroundColor: AppColors.green,
                            child: Icon(
                              categoryByName(recent[i].category).icon,
                            ),
                          ),
                          title: Text(
                            recent[i].note.isEmpty
                                ? l10n.categoryLabel(recent[i].category)
                                : recent[i].note,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            '${l10n.categoryLabel(recent[i].category)} · ${formatShortDate(l10n, recent[i].createdAt)}',
                          ),
                          trailing: Text(
                            store.money(recent[i].amount),
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HomeTop extends StatelessWidget {
  const _HomeTop({
    required this.amount,
    required this.days,
    required this.remaining,
  });

  final int amount;
  final int days;
  final int remaining;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final money = StashScope.of(context).money;
    final top = MediaQuery.paddingOf(context).top;
    final over = remaining < 0;
    return ColoredBox(
      color: AppColors.green,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, top + 8, 8, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/branding/stash_icon.png',
                    width: 36,
                    height: 36,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Stash',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                const SettingsButton(onDark: true),
              ],
            ),
            const SizedBox(height: 22),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.safeToSpendToday,
                    style: const TextStyle(
                      color: AppColors.gold,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    money(amount),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    over
                        ? l10n.overThisMonth(money(remaining.abs()))
                        : l10n.daysLeft(days),
                    style: const TextStyle(color: Color(0xFFD5E6DB)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthCard extends StatelessWidget {
  const _MonthCard({
    required this.spent,
    required this.spendable,
    required this.month,
  });

  final int spent;
  final int spendable;
  final String month;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final money = StashScope.of(context).money;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(month, style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 4),
            Text(
              l10n.spentOf(money(spent), money(spendable)),
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class _BucketRow extends StatelessWidget {
  const _BucketRow({
    required this.label,
    required this.percent,
    required this.amount,
  });

  final String label;
  final int percent;
  final String amount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Text('$percent%', style: const TextStyle(color: AppColors.muted)),
          const SizedBox(width: 12),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Text(title, style: const TextStyle(color: AppColors.muted)),
      ),
    );
  }
}
