import 'package:flutter/material.dart';
import 'package:recheck/models/subscription.dart';

class SubsStatus {
  Color getStatusColor(Subscription subscription) {
    if (subscription.lastPaymentDate == null) {
      return Colors.red.shade400;
    } else {
      if (subscription.isOverdue) {
        return Colors.orange.shade400;
      } else if (subscription.isPaid) {
        return Colors.green.shade400;
      } else {
        return Colors.grey.shade400;
      }
    }
  }
}
