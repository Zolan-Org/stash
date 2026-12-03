import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stash/core/constants/spend_categories.dart';
import 'package:stash/core/format/money_format.dart';
import 'package:stash/core/l10n/app_copy.dart';
import 'package:stash/core/theme/app_colors.dart';
import 'package:stash/data/store/stash_store.dart';
import 'package:stash/l10n/app_localizations.dart';

class AddExpenseSheet extends StatefulWidget {
  const AddExpenseSheet({required this.store, super.key});

  final StashStore store;

  @override
  State<AddExpenseSheet> createState() => _AddExpenseSheetState();
}

class _AddExpenseSheetState extends State<AddExpenseSheet> {
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  String _category = spendCategories.first.name;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _save() {
    final amount = parseMoney(_amountController.text);
    if (amount == null || amount <= 0) {
      return;
    }
    widget.store.addExpense(
      amount: amount,
      category: _category,
      note: _noteController.text,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.addExpense,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _amountController,
            autofocus: true,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              prefixText: widget.store.currency.symbol,
              hintText: l10n.amount,
            ),
            onSubmitted: (_) => _save(),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final category in spendCategories)
                ChoiceChip(
                  label: Text(l10n.categoryLabel(category.name)),
                  avatar: Icon(category.icon, size: 18),
                  selected: _category == category.name,
                  selectedColor: AppColors.greenSoft,
                  labelStyle: TextStyle(
                    color: _category == category.name
                        ? AppColors.green
                        : AppColors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                  side: BorderSide(
                    color: _category == category.name
                        ? AppColors.green
                        : AppColors.line,
                  ),
                  onSelected: (_) => setState(() => _category = category.name),
                ),
            ],
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _noteController,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(hintText: l10n.noteOptional),
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _save, child: Text(l10n.saveExpense)),
        ],
      ),
    );
  }
}
