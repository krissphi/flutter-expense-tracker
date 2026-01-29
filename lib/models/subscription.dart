import 'package:recheck/utils/date_helper.dart';
import 'package:recheck/utils/formatter.dart';

enum SubscriptionType {
  daily("Harian"),
  weekly("Mingguan"),
  monthly("Bulanan"),
  yearly("Tahunan");

  final String label;
  const SubscriptionType(this.label);
}

class Subscription {
  final String id;
  final String title;
  final double amount;
  final DateTime startDate;
  DateTime? lastPaymentDate;
  final SubscriptionType subscriptionType;

  Subscription({
    required this.id,
    required this.title,
    required this.amount,
    required this.startDate,
    this.lastPaymentDate,
    required this.subscriptionType,
  }) : assert(title.trim().isNotEmpty),
       assert(amount >= 0);

  String get formattedAmount => amountFormat.format(amount);
  String get formattedStartDate => dateFormat.format(startDate);
  String get formattedLastPaymentDate =>
      lastPaymentDate != null ? dateFormat.format(lastPaymentDate!) : '';

  DateTime get nextPaymentDate {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Ambil titik awal perhitungan
    DateTime checkDate = lastPaymentDate ?? startDate;

    // Skenario 1: Tanggal awal sudah di masa depan
    if (checkDate.isAfter(today)) return checkDate;

    // Skenario 2: Cari tanggal jatuh tempo berikutnya
    // Kita tambahkan siklus sampai melewati atau tepat pada hari ini
    while (checkDate.isBefore(today)) {
      checkDate = _addCycle(checkDate);
    }

    // Skenario 3: Jika hari ini sudah dibayar,
    // maka jatuh tempo sebenarnya adalah siklus berikutnya lagi
    if (lastPaymentDate != null) {
      // Kita cek apakah pembayaran terakhir itu untuk siklus "saat ini"
      // Caranya: bandingkan lastPaymentDate dengan today
      // Jika lastPaymentDate == today atau di masa depan (relatif terhadap siklus)
      // Tapi cara paling aman adalah:
      // jika checkDate == lastPaymentDate, tambahkan 1 siklus lagi.
      if (checkDate.isAtSameMomentAs(lastPaymentDate!)) {
        return _addCycle(checkDate);
      }
    }

    return checkDate;
  }

  DateTime _addCycle(DateTime date) {
    switch (subscriptionType) {
      case SubscriptionType.daily:
        return date.add(const Duration(days: 1));
      case SubscriptionType.weekly:
        return date.add(const Duration(days: 7));
      case SubscriptionType.monthly:
        return DateHelper.addMonths(date, 1);
      case SubscriptionType.yearly:
        return DateHelper.addMonths(date, 12);
    }
  }

  String get formattedNextPaymentDate =>
      dateMonthFormat.format(nextPaymentDate);

  bool get isPaid {
    if (lastPaymentDate == null) return false;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return lastPaymentDate!.isAfter(today) ||
        lastPaymentDate!.isAtSameMomentAs(today);
  }

  bool get mustPay {
    return isOverdue || !isPaid;
  }

  int get unpaidCycles {
    final basisDate = lastPaymentDate ?? startDate;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    if (!isOverdue && lastPaymentDate != null) return 0;

    int cycles = 0;
    DateTime tempDate = basisDate;

    while (true) {
      DateTime next = _addCycle(tempDate);

      if (next.isBefore(today) || next.isAtSameMomentAs(today)) {
        cycles++;
        tempDate = next;
      } else {
        break;
      }
    }

    // Jika belum pernah bayar, minimal 1 siklus
    return (lastPaymentDate == null && cycles == 0) ? 1 : cycles;
  }

  // Update isOverdue agar lebih sensitif terhadap hari ini
  bool get isOverdue {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // Jika hari ini == nextPaymentDate, biasanya sudah dianggap masuk masa bayar/overdue
    return today.isAfter(nextPaymentDate) ||
        today.isAtSameMomentAs(nextPaymentDate);
  }

  double get debtAmount => unpaidCycles * amount;
  String get formattedDebtAmount => amountFormat.format(debtAmount);
}
