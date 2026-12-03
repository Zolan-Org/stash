import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stash/core/format/money_format.dart';
import 'package:stash/core/l10n/app_copy.dart';
import 'package:stash/core/theme/app_colors.dart';
import 'package:stash/data/models/bucket.dart';
import 'package:stash/features/settings/settings_sheet.dart';
import 'package:stash/l10n/app_localizations.dart';
import 'package:stash/shared/widgets/stash_scope.dart';

class PlanScreen extends StatefulWidget {
  const PlanScreen({super.key});

  @override
  State<PlanScreen> createState() => _PlanScreenState();
}

class _PlanScreenState extends State<PlanScreen> {
  final TextEditingController _incomeController = TextEditingController();
  final MenuController _menuController = MenuController();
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
    final l10n = AppLocalizations.of(context);
    final plan = store.plan;
    final amounts = plan.amounts;
    final top = MediaQuery.paddingOf(context).top;
    const presets = [PlanPreset.starting, PlanPreset.debt, PlanPreset.building];

    return ListView(
      padding: EdgeInsets.fromLTRB(20, top + 8, 20, 28),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.navPlan,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
            ),
            const SettingsButton(),
          ],
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _incomeController,
          keyboardType: TextInputType.number,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            const _GroupDigitsFormatter(),
          ],
          decoration: InputDecoration(
            prefixText: store.currency.symbol,
            hintText: l10n.takeHomeHint,
          ),
          onChanged: (value) => store.setIncome(parseMoney(value) ?? 0),
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            return MenuAnchor(
              controller: _menuController,
              style: MenuStyle(
                backgroundColor: const WidgetStatePropertyAll(AppColors.card),
                surfaceTintColor: const WidgetStatePropertyAll(
                  Colors.transparent,
                ),
                elevation: const WidgetStatePropertyAll(2),
                minimumSize: WidgetStatePropertyAll(
                  Size(constraints.maxWidth, 48),
                ),
              ),
              alignmentOffset: const Offset(0, 6),
              menuChildren: [
                for (final preset in presets)
                  MenuItemButton(
                    onPressed: () => store.applyPreset(preset),
                    child: Text(l10n.presetLabel(preset)),
                  ),
              ],
              builder: (context, controller, child) {
                return Material(
                  color: AppColors.paper,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: const BorderSide(color: AppColors.line),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      if (controller.isOpen) {
                        controller.close();
                      } else {
                        controller.open();
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.presetLabel(plan.preset),
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Icon(
                            controller.isOpen
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: AppColors.muted,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
        const SizedBox(height: 20),
        for (final bucket in Bucket.values) ...[
          _ShareRow(
            label: l10n.bucketLabel(bucket),
            percent: plan.percentOf(bucket),
            amount: store.money(amounts[bucket]!),
            onMinus: () => store.setBucket(bucket, plan.percentOf(bucket) - 1),
            onPlus: () => store.setBucket(bucket, plan.percentOf(bucket) + 1),
          ),
          if (bucket != Bucket.savings)
            const Divider(height: 1, indent: 0, endIndent: 0),
        ],
      ],
    );
  }
}

class _ShareRow extends StatelessWidget {
  const _ShareRow({
    required this.label,
    required this.percent,
    required this.amount,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final int percent;
  final String amount;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 2),
                Text(
                  amount,
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: percent > 0 ? onMinus : null,
            icon: const Icon(Icons.remove, size: 18),
          ),
          SizedBox(
            width: 44,
            child: Text(
              '$percent%',
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: percent < 100 ? onPlus : null,
            icon: const Icon(Icons.add, size: 18),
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
