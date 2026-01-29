import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:recheck/models/expense.dart';
import 'package:recheck/models/subscription.dart';
import 'package:recheck/services/subsciption_service.dart';
import 'package:recheck/widgets/forms/amount_input.dart';
import 'package:recheck/widgets/forms/subs_detail_input.dart';
import 'package:recheck/widgets/forms/title_input.dart';

class SubsForm extends StatefulWidget {
  const SubsForm({super.key});

  @override
  State<SubsForm> createState() => _SubsFormState();
}

class _SubsFormState extends State<SubsForm> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? _startDate = DateTime.now();
  SubscriptionType _subscriptionType = SubscriptionType.monthly;
  final CurrencyTextInputFormatter _formatter =
      CurrencyTextInputFormatter.currency(
        locale: 'id',
        symbol: '',
        decimalDigits: 0,
      );

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _presentDatePicker() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate,
      lastDate: now,
    );
    setState(() {
      _startDate = pickedDate;
    });
  }

  void _submitData() {
    final enteredTitle = _titleController.text;
    num amount = _formatter.getUnformattedValue();
    final enteredAmount = amount.toDouble();
    final selectedDate = _startDate;
    final subscriptionType = _subscriptionType;

    if (enteredTitle.isEmpty || enteredAmount < 0 || selectedDate == null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Input Tidak Valid'),
          content: const Text('Pastikan semua diisi dengan benar.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text('Oke'),
            ),
          ],
        ),
      );
      return;
    }

    final newSub = Subscription(
      id: uuid.v4(),
      title: enteredTitle,
      amount: enteredAmount,
      subscriptionType: subscriptionType,
      startDate: selectedDate,
      lastPaymentDate: null,
    );

    SubsService().addSub(newSub);
    Navigator.of(context).pop(newSub);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) => SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: constraints.maxWidth,
            minHeight: constraints.maxHeight,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Tambah Langganan',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text(
                      "Batal",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                ],
              ),
              AmountInput(
                amountController: _amountController,
                formatter: _formatter,
              ),
              TitleInput(titleController: _titleController),

              SubsDetailInput(
                subscriptionType: _subscriptionType,
                startDate: _startDate,
                onSubscriptionTypeChanged: (SubscriptionType? value) {
                  setState(() {
                    _subscriptionType = value!;
                  });
                },
                onStartDateTapped: _presentDatePicker,
              ),
              const SizedBox(height: 8),
              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: _submitData,
                  child: Text(
                    'Tambah Langganan',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
