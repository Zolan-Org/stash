import 'package:flutter/material.dart';
import 'package:stash/core/constants/spend_categories.dart';
import 'package:stash/core/format/date_format.dart';
import 'package:stash/core/format/money_format.dart';
import 'package:stash/core/theme/app_colors.dart';
import 'package:stash/data/models/bucket.dart';
import 'package:stash/shared/widgets/section_label.dart';
import 'package:stash/shared/widgets/stash_scope.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = StashScope.of(context);
    final now = DateTime.now();
    final remaining = store.remainingInMonth(now);
    final spendable = store.spendableAmount;
    final spent = store.spentInMonth(now);
    final safe = store.safeToday(now);
    final days = daysLeftInMonth(now);
    final progress = spendable == 0 ? 0.0 : (spent / spendable).clamp(0.0, 1.0);
    final amounts = store.bucketAmounts;
    final recent = store.recentExpenses;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        const _BrandHeader(),
        const SizedBox(height: 20),
        _SafeCard(
          amount: safe,
          days: days,
          remaining: remaining,
        ),
        const SizedBox(height: 16),
        _MonthCard(
          spent: spent,
          spendable: spendable,
          remaining: remaining,
          progress: progress,
          month: formatMonth(now),
        ),
        const SizedBox(height: 24),
        const SectionLabel('This payday'),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                for (final bucket in Bucket.values)
                  _BucketRow(
                    label: bucket.label,
                    percent: store.plan.percentOf(bucket),
                    amount: amounts[bucket]!,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const SectionLabel('Recent'),
        const SizedBox(height: 10),
        if (recent.isEmpty)
          const _EmptyCard(
            title: 'No spending logged yet',
            body: 'Add an expense from the Spend tab. It takes a few seconds.',
          )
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
                      child: Icon(categoryByName(recent[i].category).icon),
                    ),
                    title: Text(
                      recent[i].note.isEmpty
                          ? recent[i].category
                          : recent[i].note,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${recent[i].category} · ${formatShortDate(recent[i].createdAt)}',
                    ),
                    trailing: Text(
                      formatMoney(recent[i].amount),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            'assets/branding/stash_icon.png',
            width: 44,
            height: 44,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Stash',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),
            const Text(
              'Keep what you mean to keep',
              style: TextStyle(color: AppColors.muted, fontSize: 13),
            ),
          ],
        ),
      ],
    );
  }
}

class _SafeCard extends StatelessWidget {
  const _SafeCard({
    required this.amount,
    required this.days,
    required this.remaining,
  });

  final int amount;
  final int days;
  final int remaining;

  @override
  Widget build(BuildContext context) {
    final over = remaining < 0;
    final dayWord = days == 1 ? 'day' : 'days';
    final detail = over
        ? 'Over this month by ${formatMoney(remaining.abs())}'
        : '$days $dayWord left · ${formatMoney(remaining)} still to spend';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
      decoration: BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SAFE TO SPEND TODAY',
            style: TextStyle(
              color: AppColors.gold,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            formatMoney(amount),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            detail,
            style: const TextStyle(color: Color(0xFFD5E6DB), fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _MonthCard extends StatelessWidget {
  const _MonthCard({
    required this.spent,
    required this.spendable,
    required this.remaining,
    required this.progress,
    required this.month,
  });

  final int spent;
  final int spendable;
  final int remaining;
  final double progress;
  final String month;

  @override
  Widget build(BuildContext context) {
    final over = remaining < 0;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(month, style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 4),
            Text(
              '${formatMoney(spent)} spent of ${formatMoney(spendable)}',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: AppColors.greenSoft,
                color: over ? AppColors.clay : AppColors.green,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              over
                  ? 'Must spend and wants are used up'
                  : '${formatMoney(remaining)} left for must-spend and wants',
              style: TextStyle(color: over ? AppColors.clay : AppColors.muted),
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
  final int amount;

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
          Text(
            '$percent%',
            style: const TextStyle(color: AppColors.muted),
          ),
          const SizedBox(width: 12),
          Text(
            formatMoney(amount),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(body, style: const TextStyle(color: AppColors.muted)),
          ],
        ),
      ),
    );
  }
}
