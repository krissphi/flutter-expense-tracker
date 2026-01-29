import 'dart:async';

import 'package:flutter/material.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:recheck/empty_screen.dart';
import 'package:recheck/models/expense.dart';
import 'package:recheck/services/expense_service.dart';
import 'package:recheck/widgets/swipe_to_delete.dart';

class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key});

  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  final expenseService = ExpenseService();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: expenseService.expenseStream,
      builder: (context, snapshot) {
        List<Expense> expenses = expenseService.allExpenses;
        if (expenses.isEmpty) {
          return EmptyScreen(
            icon: Icons.inbox_outlined,
            title: 'Belum ada pengeluaran',
            subtitle: 'Catat pengeluaran supaya biaya terkontrol.',
          );
        }

        return GroupedListView<Expense, String>(
          elements: expenses,
          groupBy: (expense) => expense.formattedMonth,
          groupComparator: (String group1, String group2) {
            final expense1 = expenses.firstWhere(
              (e) => e.formattedMonth == group1,
            );
            final expense2 = expenses.firstWhere(
              (e) => e.formattedMonth == group2,
            );
            return expense2.date.compareTo(expense1.date);
          },
          itemComparator: (item1, item2) => item2.date.compareTo(item1.date),
          order: GroupedListOrder.ASC,
          useStickyGroupSeparators: true,
          groupSeparatorBuilder: (String groupValue) => Container(
            color: Theme.of(context).colorScheme.surface,
            padding: const EdgeInsets.all(8.0),
            child: Text(
              groupValue,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
          itemBuilder: (ctx, expense) {
            return Column(
              children: [
                InkWell(
                  onTap: () {},
                  child: SwipeToDelete(
                    dismissKey: ValueKey(expense.id),
                    onDismissed: (direction) {
                      final tempData = expense;
                      expenseService.deleteExpense(expense.id);

                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        final messenger = ScaffoldMessenger.of(context);
                        messenger.clearSnackBars();
                        final controller = messenger.showSnackBar(
                          SnackBar(
                            duration: const Duration(days: 365),
                            behavior: SnackBarBehavior.floating,
                            content: const Text('Item dihapus!'),
                            action: SnackBarAction(
                              label: 'UNDO',
                              onPressed: () {
                                expenseService.addExpense(tempData);
                              },
                            ),
                          ),
                        );

                        Timer(const Duration(seconds: 3), () {
                          controller.close();
                        });
                      });
                    },
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: expense.category.color.withAlpha(30),
                        foregroundColor: expense.category.color,
                        child: Icon(expense.category.icon),
                      ),
                      title: Text(
                        expense.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      subtitle: Text(
                        expense.formattedDate,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      trailing: Text(
                        expense.formattedAmount,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                  ),
                ),
                Divider(height: 1),
              ],
            );
          },
        );
      },
    );
  }
}
