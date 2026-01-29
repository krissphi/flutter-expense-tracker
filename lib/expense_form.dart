import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:recheck/models/expense.dart';
import 'package:recheck/services/expense_service.dart';
import 'package:recheck/widgets/forms/amount_input.dart';
import 'package:recheck/widgets/forms/category_input.dart';
import 'package:recheck/widgets/forms/expense_detail_input.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  ExpenseCategory _selectedCategory = ExpenseCategory.food;
  DateTime? _selectedDate = DateTime.now();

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
      _selectedDate = pickedDate;
    });
  }

  void _submitData() {
    final enteredTitle = _titleController.text;
    num amount = _formatter.getUnformattedValue();
    final enteredAmount = amount.toDouble();
    final selectedDate = _selectedDate;
    final selectedCategory = _selectedCategory;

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

    final newExpense = Expense(
      id: uuid.v4(),
      title: enteredTitle,
      amount: enteredAmount,
      date: selectedDate,
      category: selectedCategory,
    );

    ExpenseService().addExpense(newExpense);
    Navigator.of(context).pop();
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
                      'Tambah Pengeluaran',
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

              CategoryInput(
                selectedCategory: _selectedCategory,
                onCategoryChanged: (category) {
                  FocusScope.of(context).unfocus();
                  setState(() {
                    _selectedCategory = category;
                  });
                },
              ),

              ExpenseDetailInput(
                titleController: _titleController,
                selectedDate: _selectedDate,
                onDatePicker: () {
                  FocusScope.of(context).unfocus();
                  _presentDatePicker();
                },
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
                  onPressed: _submitData,
                  child: Text(
                    'Tambah Pengeluaran',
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
