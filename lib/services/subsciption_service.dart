import 'package:hive_ce/hive.dart';
import 'package:recheck/models/subscription.dart';

class SubsService {
  final Box<Subscription> box = Hive.box<Subscription>('subscriptionBox');

  Stream<BoxEvent> get subsStream => box.watch();

  List<Subscription> get allSubs {
    final subs = box.values.toList();
    subs.sort((a, b) => a.title.compareTo(b.title));
    return subs;
  }

  List<Subscription> get activeSubs {
    final subs = box.values.where((sub) => sub.isPaid).toList();
    subs.sort((a, b) => a.title.compareTo(b.title));
    return subs;
  }

  double get totalSubs {
    double total = 0.0;
    for (var sub in box.values) {
      total += sub.amount;
    }
    return total;
  }

  void addSub(Subscription sub) {
    box.put(sub.id, sub);
  }

  void updateSub(Subscription sub) {
    if (box.containsKey(sub.id)) {
      box.put(sub.id, sub);
    } else {
      throw Exception('Subscription with id ${sub.id} does not exist.');
    }
  }

  void deleteSub(String id) {
    box.delete(id);
  }
}
