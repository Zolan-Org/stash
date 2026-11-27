import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stash/core/format/money_format.dart';
import 'package:stash/core/theme/app_colors.dart';
import 'package:stash/data/models/bucket.dart';
import 'package:stash/data/plan_math.dart';
import 'package:stash/shared/widgets/section_label.dart';
import 'package:stash/shared/widgets/stash_scope.dart';

class PlanScreen extends StatefulWidget {
  const PlanScreen({super.key});

  @override
  State<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends State<PlanScreen> {
  final TextEditingController _incomeController = TextEditingController();
  var _seeded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_seeded) {
      return;
    }
    _incomeController.text = formatGrouped(StashScope.of(context).plan.income);
    _seeded = true;
  }

  @override
  void dispose() {
    _incomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = StashScope.of(context);
    final plan = store.plan;
    final amounts = plan.amounts;
    final presets = [
      PlanPreset.starting,
      PlanPreset.debt,
      PlanPreset.building,
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      children: [
        Text(
          'Payday split',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Divide take-home pay before spending starts.',
          style: TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 20),
        const SectionLabel('Monthly income'),
        const SizedBox(height: 10),
        TextField(
          controller: _incomeController,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            const _GroupDigitsFormatter(),
          ],
          decoration: const InputDecoration(
            prefixText: 'Ks ',
            hintText: 'Take-home pay',
          ),
          onChanged: (value) {
            store.setIncome(parseMoney(value) ?? 0);
          },
        ),
        const SizedBox(height: 20),
        const SectionLabel('Preset'),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final preset in presets)
              ChoiceChip(
                label: Text(preset.label),
                selected: plan.preset == preset,
                selectedColor: AppColors.greenSoft,
                labelStyle: TextStyle(
                  color: plan.preset == preset ? AppColors.green : AppColors.ink,
                  fontWeight: FontWeight.w600,
                ),
                side: BorderSide(
                  color: plan.preset == preset ? AppColors.green : AppColors.line,
                ),
                onSelected: (_) => store.applyPreset(preset),
              ),
            if (plan.preset == PlanPreset.custom)
              const ChoiceChip(
                label: Text('Custom'),
                selected: true,
                selectedColor: AppColors.greenSoft,
                labelStyle: TextStyle(
                  color: AppColors.green,
                  fontWeight: FontWeight.w600,
                ),
                side: BorderSide(color: AppColors.green),
                onSelected: null,
              ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          planStatus(plan),
          style: const TextStyle(color: AppColors.muted, height: 1.4),
        ),
        const SizedBox(height: 20),
        const SectionLabel('Shares'),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              children: [
                for (final bucket in Bucket.values)
                  _ShareSlider(
                    label: bucket.label,
                    detail: bucket.detail,
                    percent: plan.percentOf(bucket),
                    amount: amounts[bucket]!,
                    onChanged: (value) => store.setBucket(bucket, value.round()),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Safe to spend is must spend plus wants. The rest leaves your spending balance on payday.',
                    style: TextStyle(color: AppColors.muted, height: 1.4),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '${plan.totalPercent}%',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppColors.green,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ShareSlider extends StatelessWidget {
  const _ShareSlider({
    required this.label,
    required this.detail,
    required this.percent,
    required this.amount,
    required this.onChanged,
  });

  final String label;
  final String detail;
  final int percent;
  final int amount;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              Text(
                '$percent%',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.green,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                formatMoney(amount),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          Text(detail, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
          Slider(
            value: percent.toDouble(),
            max: 100,
            divisions: 100,
            label: '$percent%',
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _GroupDigitsFormatter extends TextInputFormatter {
  const _GroupDigitsFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final amount = parseMoney(newValue.text);
    if (amount == null) {
      return const TextEditingValue(text: '');
    }
    final formatted = formatGrouped(amount);
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
