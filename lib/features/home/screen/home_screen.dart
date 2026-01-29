import 'dart:async';

import 'package:flutter/material.dart';
import 'package:recheck/empty_screen.dart';
import 'package:recheck/models/expense.dart';
import 'package:recheck/models/subscription.dart';
import 'package:recheck/services/expense_service.dart';
import 'package:recheck/services/subsciption_service.dart';
import 'package:recheck/utils/formatter.dart';
import 'package:recheck/widgets/swipe_to_delete.dart';
import 'package:rxdart/rxdart.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseService = ExpenseService();
    final subService = SubsService();

    final mergedStream = MergeStream([
      expenseService.expenseStream,
      subService.subsStream,
    ]);

    return StreamBuilder(
      stream: mergedStream,
      builder: (context, snapshot) {
        String totalAmount = amountFormat.format(expenseService.currentExpense);
        List<Expense> expenses = expenseService.todayExpenses;
        List<Subscription> subs = subService.activeSubs;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.all(16.0),
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 42.0),
              width: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.0),
                color: Theme.of(context).colorScheme.primaryContainer,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    totalAmount,
                    textAlign: TextAlign.right,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Pengeluaran Bulan Ini",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),

            if (subs.isNotEmpty) ...[
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16.0),
                height: 56,
                child: ListView.separated(
                  separatorBuilder: (ctx, index) => SizedBox(width: 8),
                  scrollDirection: Axis.horizontal,
                  itemCount: subs.length,
                  itemBuilder: (ctx, index) {
                    final sub = subs[index];
                    return Chip(
                      backgroundColor: Colors.green.withAlpha(30),
                      labelStyle: TextStyle(
                        color: Colors.green[800],
                        fontWeight: FontWeight.bold,
                      ),
                      label: Text(sub.title),
                    );
                  },
                ),
              ),
            ],

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Pengeluaran Hari Ini",
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
            Expanded(
              child: expenses.isEmpty
                  ? EmptyScreen(
                      icon: Icons.inbox_outlined,
                      title: 'Belum ada transaksi hari ini',
                    )
                  : ListView.separated(
                      separatorBuilder: (ctx, index) => Divider(height: 1),
                      itemCount: expenses.length,
                      itemBuilder: (ctx, index) {
                        final expense = expenses[index];
                        return InkWell(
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
                                backgroundColor: expense.category.color
                                    .withAlpha(30),
                                foregroundColor: expense.category.color,
                                child: Icon(expense.category.icon),
                              ),
                              title: Text(
                                expense.title,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              trailing: Text(
                                expense.formattedAmount,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
