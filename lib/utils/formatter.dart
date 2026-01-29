import 'package:intl/intl.dart';

final DateFormat monthFormat = DateFormat("MMMM yyyy", "id_ID");
final DateFormat dateFormat = DateFormat("d MMMM yyyy", "id_ID");
final DateFormat dateMonthFormat = DateFormat("d MMM", "id_ID");
final DateFormat dateNumFormat = DateFormat("dd/MM/yyyy", "id_ID");
final amountFormat = NumberFormat.currency(locale: "id_ID", symbol: "Rp");

