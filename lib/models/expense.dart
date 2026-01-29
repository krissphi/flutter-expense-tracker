import 'package:flutter/material.dart';
import 'package:recheck/utils/formatter.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

enum ExpenseCategory {
  food("Makanan", Icons.fastfood, Color(0xFFF59E0B)), // Amber
  travel("Transport", Icons.directions_car, Color(0xFF3B82F6)), // Blue
  shopping("Belanja", Icons.shopping_bag, Color(0xFFEC4899)), // Pink
  utilities("Tagihan", Icons.receipt_long, Color(0xFFFBBF24)), // Yellow
  subscription("Langganan", Icons.subscriptions, Color(0xFF10B981)), // Emerald
  others("Lainnya", Icons.category, Color(0xFF8B5CF6)); // Purple

  final String label;
  final IconData icon;
  final Color color;

  const ExpenseCategory(this.label, this.icon, this.color);
}

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseCategory category;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  }) : assert(title.trim().isNotEmpty),
       assert(amount >= 0);

  String get formattedMonth => monthFormat.format(date);
  String get formattedDate => dateFormat.format(date);
  String get formattedAmount => amountFormat.format(amount);
}
