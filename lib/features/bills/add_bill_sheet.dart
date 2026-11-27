import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stash/core/format/date_format.dart';
import 'package:stash/core/format/money_format.dart';
import 'package:stash/core/theme/app_colors.dart';
import 'package:stash/data/store/stash_store.dart';

class AddBillSheet extends StatefulWidget {
  const AddBillSheet({required this.store, super.key});

  final StashStore store;

  @override
  State<AddBillSheet> createState() => _AddBillSheetState();
}

class _AddBillSheetState extends State<AddBillSheet> {
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  int _dueDay = 1;

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _save() {
    final amount = parseMoney(_amountController.text);
    final name = _nameController.text.trim();
    if (name.isEmpty || amount == null || amount <= 0) {
      return;
    }
    widget.store.addBill(name: name, amount: amount, dueDay: _dueDay);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 20 + bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add bill',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _nameController,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(hintText: 'Rent, phone, loan'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              prefixText: 'Ks ',
              hintText: 'Amount',
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Due day',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              IconButton(
                onPressed: _dueDay > 1 ? () => setState(() => _dueDay--) : null,
                icon: const Icon(Icons.remove_circle_outline),
              ),
              Text(
                ordinalDay(_dueDay),
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: AppColors.green,
                ),
              ),
              IconButton(
                onPressed: _dueDay < 31 ? () => setState(() => _dueDay++) : null,
                icon: const Icon(Icons.add_circle_outline),
              ),
            ],
          ),
          const SizedBox(height: 8),
          FilledButton(onPressed: _save, child: const Text('Save bill')),
        ],
      ),
    );
  }
}
