import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:recheck/models/expense.dart';

class ExpenseService {
  /// Returns a map of month (1-12) to total spending for a given year
  Map<int, double> monthlySpendingByYear(int year) {
    final Map<int, double> monthlyTotals = {
      for (var m = 1; m <= 12; m++) m: 0.0,
    };
    final filterData = box.values.where((expense) => expense.date.year == year);
    for (var expense in filterData) {
      final month = expense.date.month;
      monthlyTotals[month] = (monthlyTotals[month] ?? 0) + expense.amount;
    }
    return monthlyTotals;
  }

  final Box<Expense> box = Hive.box<Expense>('expenseBox');

  Stream<BoxEvent> get expenseStream => box.watch();

  List<Expense> get allExpenses {
    final expenses = box.values.toList();
    expenses.sort((a, b) => b.date.compareTo(a.date));
    return expenses;
  }

  List<Expense> get monthlyExpenses {
    final now = DateTime.now();
    final filterData = box.values.where(
      (expense) =>
          expense.date.month == now.month && expense.date.year == now.year,
    );

    final expenses = filterData.toList();
    expenses.sort((a, b) => b.date.compareTo(a.date));
    return expenses;
  }

  double calculateByMonth(int month, int year) {
    double total = 0.0;

    final filterData = box.values.where(
      (expense) => expense.date.month == month && expense.date.year == year,
    );

    for (var expense in filterData) {
      total += expense.amount;
    }

    return total;
  }

  double get currentExpense {
    final now = DateTime.now();
    final total = calculateByMonth(now.month, now.year);
    return total;
  }

  List<Expense> get todayExpenses {
    final now = DateTime.now();
    final filterData = box.values.where(
      (expense) =>
          expense.date.day == now.day &&
          expense.date.month == now.month &&
          expense.date.year == now.year,
    );
    final expenses = filterData.toList();
    expenses.sort((a, b) => b.date.compareTo(a.date));
    return expenses;
  }

  Map<ExpenseCategory, double> spendingByCategory(int month, int year) {
    final Map<ExpenseCategory, double> categoryTotals = {};

    final filterData = box.values.where(
      (expense) => expense.date.month == month && expense.date.year == year,
    );

    for (var expense in filterData) {
      categoryTotals[expense.category] =
          (categoryTotals[expense.category] ?? 0) + expense.amount;
    }

    final sortedCategories = categoryTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Map.fromEntries(sortedCategories);
  }

  Map<int, double> dailySpendingInMonth(int month, int year) {
    final Map<int, double> dailyTotals = {};

    final filterData = box.values.where(
      (expense) => expense.date.month == month && expense.date.year == year,
    );

    for (var expense in filterData) {
      final day = expense.date.day;
      dailyTotals[day] = (dailyTotals[day] ?? 0) + expense.amount;
    }

    return dailyTotals;
  }

  List<Expense> getTopExpenses(int month, int year) {
    final filterData = box.values
        .where(
          (expense) => expense.date.month == month && expense.date.year == year,
        )
        .toList();

    filterData.sort((a, b) => b.amount.compareTo(a.amount));
    return filterData.take(5).toList();
  }

  Map<int, double> spendingByDayOfWeek(int month, int year) {
    // Key 1 = Senin, 7 = Minggu (sesuai standar DateTime di Dart)
    final Map<int, double> dayOfWeekTotals = {
      1: 0.0,
      2: 0.0,
      3: 0.0,
      4: 0.0,
      5: 0.0,
      6: 0.0,
      7: 0.0,
    };

    final filterData = box.values.where(
      (expense) => expense.date.month == month && expense.date.year == year,
    );

    for (var expense in filterData) {
      final dayOfWeek = expense.date.weekday;
      dayOfWeekTotals[dayOfWeek] =
          (dayOfWeekTotals[dayOfWeek] ?? 0) + expense.amount;
    }

    return dayOfWeekTotals;
  }

  Map<String, double> getLast6MonthsSpending() {
    final Map<String, double> results = {};
    final now = DateTime.now();

    for (int i = 4; i >= 0; i--) {
      final date = DateTime(now.year, now.month - i);
      final total = calculateByMonth(date.month, date.year);

      const monthNames = [
        '',
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      final label =
          "${monthNames[date.month]} ${date.year.toString().substring(2)}";

      results[label] = total;
    }
    return results;
  }

  void addExpense(Expense expense) {
    box.put(expense.id, expense);
  }

  void updateExpense(Expense expense) {
    if (box.containsKey(expense.id)) {
      box.put(expense.id, expense);
    } else {
      throw Exception('Expense with id ${expense.id} does not exist.');
    }
  }

  void deleteExpense(String id) {
    box.delete(id);
  }
}
