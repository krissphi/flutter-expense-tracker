import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:recheck/expense_form.dart';
import 'package:recheck/features/expense/screen/expense_screen.dart';
import 'package:recheck/features/home/screen/home_screen.dart';
import 'package:recheck/features/insight/screen/insight_screen.dart';
import 'package:recheck/features/subscription/screen/subs_screen.dart';
import 'package:recheck/models/expense.dart';
import 'package:recheck/subs_form.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final box = Hive.box<Expense>('expenseBox');

  int _selectedScreen = 0;

  void onChangeScreen(int index) {
    setState(() {
      _selectedScreen = index;
    });
  }

  void _openAddExpenseOverlay() {
    showModalBottomSheet(
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (ctx) {
        if (_selectedScreen == 2) {
          return SubsForm();
        }

        return ExpenseForm();
      },
    );
  }

  final screens = [
    HomeScreen(),
    ExpenseScreen(),
    SubsScreen(),
    InsightScreen(),
  ];

  String get label {
    switch (_selectedScreen) {
      case 0:
        return 'RECHECK';
      case 1:
        return 'PENGELUARAN';
      case 2:
        return 'LANGGANAN';
      case 3:
        return 'STATISTIK';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
        title: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _openAddExpenseOverlay,
            icon: const Icon(Icons.add),
            tooltip: 'Tambah Data',
          ),
        ],
      ),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: IndexedStack(index: _selectedScreen, children: screens),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedScreen,
        onTap: onChangeScreen,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(
            icon: Icon(Icons.money_off),
            label: 'Pengeluaran',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.repeat_rounded),
            label: 'Langganan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.insights),
            label: 'Statistik',
          ),
        ],
      ),
    );
  }
}
