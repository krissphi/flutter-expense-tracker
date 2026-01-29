import 'package:hive_ce/hive_ce.dart';
import 'package:recheck/models/expense.dart';
import 'package:recheck/models/subscription.dart';

@GenerateAdapters([
  AdapterSpec<Expense>(),
  AdapterSpec<ExpenseCategory>(),
  AdapterSpec<Subscription>(),
  AdapterSpec<SubscriptionType>(),
])
part 'hive_adapters.g.dart';
