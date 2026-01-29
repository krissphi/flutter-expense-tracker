import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:recheck/features/subscription/widgets/payment_card.dart';
import 'package:recheck/models/expense.dart';
import 'package:recheck/models/subscription.dart';
import 'package:recheck/services/expense_service.dart';
import 'package:recheck/services/subsciption_service.dart';
import 'package:recheck/widgets/forms/amount_input.dart';
import 'package:recheck/widgets/forms/title_input.dart';

class PaySubs extends StatefulWidget {
  const PaySubs({super.key, required this.sub, this.colorStatus});
  final Subscription sub;
  final Color? colorStatus;

  @override
  State<PaySubs> createState() => _PaySubsState();
}

class _PaySubsState extends State<PaySubs> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? newRenewalDate;
  SubscriptionType subscriptionType = SubscriptionType.monthly;
  DateTime? startDate;
  double? debt;
  final SubsService subsService = SubsService();
  final ExpenseService expenseService = ExpenseService();

  final CurrencyTextInputFormatter _formatter =
      CurrencyTextInputFormatter.currency(
        locale: 'id',
        symbol: '',
        decimalDigits: 0,
      );

  @override
  void initState() {
    super.initState();
    _titleController.text = widget.sub.title;
    if (widget.sub.amount > 0) {
      _amountController.text = _formatter.formatDouble(widget.sub.amount);
    }
    startDate = widget.sub.startDate;
    subscriptionType = widget.sub.subscriptionType;
    debt = widget.sub.debtAmount;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void updateSub() {
    final enteredTitle = _titleController.text;
    num amount = _formatter.getUnformattedValue();
    final enteredAmount = amount.toDouble();

    if (enteredTitle.isEmpty || enteredAmount < 0) {
      _showErrorDialog();
      return;
    }

    final updatedSubs = Subscription(
      id: widget.sub.id,
      title: enteredTitle,
      amount: enteredAmount,
      startDate: widget.sub.startDate,
      subscriptionType: subscriptionType,
      lastPaymentDate: widget.sub.lastPaymentDate,
    );

    subsService.updateSub(updatedSubs);
    Navigator.of(context).pop();
  }

  void payDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Catat Pembayaran'),
        content: Text(
          'Jumlah yang akan dibayar: ${widget.sub.formattedDebtAmount}',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              paySub();
            },
            child: const Text('Bayar'),
          ),
        ],
      ),
    );
  }

  void paySub() {
    final enteredTitle = _titleController.text;
    num amount = _formatter.getUnformattedValue();
    final enteredAmount = amount.toDouble();
    final scheduledPaymentDate = widget.sub.nextPaymentDate;

    if (enteredTitle.isEmpty || enteredAmount < 0) {
      _showErrorDialog();
      return;
    }

    final newExpense = Expense(
      id: uuid.v4(),
      title: "Bayar $enteredTitle",
      amount: widget.sub.debtAmount,
      date: DateTime.now(),
      category: ExpenseCategory.subscription,
    );

    final updateSubs = Subscription(
      id: widget.sub.id,
      title: enteredTitle,
      amount: enteredAmount,
      startDate: widget.sub.startDate,
      subscriptionType: subscriptionType,
      lastPaymentDate: scheduledPaymentDate,
    );

    expenseService.addExpense(newExpense);
    subsService.updateSub(updateSubs);
    Navigator.of(context).pop();
  }

  void _showErrorDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Input Tidak Valid'),
        content: const Text('Pastikan judul diisi dan nominal benar.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Okay'),
          ),
        ],
      ),
    );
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.sub.subscriptionType.label.toUpperCase(),
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(color: Colors.black45),
                        ),
                        Text(
                          widget.sub.title,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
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
                autofocus: false,
              ),

              TitleInput(titleController: _titleController),

              itemDetail("Tanggal Mulai", widget.sub.formattedStartDate),
              itemDetail("Jatuh Tempo", widget.sub.formattedNextPaymentDate),

              PaymentCard(
                sub: widget.sub,
                onPressed: payDialog,
                color: widget.colorStatus,
              ),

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
                  onPressed: updateSub,
                  child: Text(
                    'Perbarui Langganan',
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

  Widget itemDetail(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 8),
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        SizedBox(height: 4),
        Container(
          padding: EdgeInsets.all(16),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
          ),
          child: Text(value, style: Theme.of(context).textTheme.bodyLarge),
        ),
      ],
    );
  }
}
