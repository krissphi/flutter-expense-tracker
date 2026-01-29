import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:recheck/hive/hive_registrar.g.dart';
import 'package:recheck/main_page.dart';
import 'package:recheck/models/expense.dart';
import 'package:recheck/models/subscription.dart';
import 'package:recheck/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  await Hive.initFlutter();
  Hive.registerAdapters();

  await Hive.openBox<Expense>('expenseBox');
  await Hive.openBox<Subscription>('subscriptionBox');
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const MainPage(),
    );
  }
}
