import 'package:flutter/material.dart';
import 'package:recheck/features/insight/widgets/expense_pie_chart.dart';
import 'package:recheck/features/insight/widgets/monthly_bar_chart.dart';
import 'package:recheck/services/expense_service.dart';

class InsightScreen extends StatelessWidget {
  const InsightScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseService = ExpenseService();
    return SingleChildScrollView(
      child: StreamBuilder(
        stream: expenseService.expenseStream,
        builder: (context, snapshot) {
          final now = DateTime.now();
          final monthlyData = expenseService.getLast6MonthsSpending();
          final categoryData = expenseService.spendingByCategory(
            now.month,
            now.year,
          );
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                MonthlyBarChart(data: monthlyData),
                ExpensePieChart(data: categoryData),
              ],
            ),
          );
        },
      ),
    );
  }
}
