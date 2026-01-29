import 'dart:async';

import 'package:flutter/material.dart';
import 'package:recheck/empty_screen.dart';
import 'package:recheck/features/subscription/widgets/paysubs.dart';
import 'package:recheck/models/subscription.dart';
import 'package:recheck/services/subsciption_service.dart';
import 'package:recheck/utils/subs_status.dart';
import 'package:recheck/widgets/swipe_to_delete.dart';

enum SubscriptionStatus { inactive, unpaid, overdue, active }

class SubsScreen extends StatelessWidget {
  const SubsScreen({super.key});

  void _paySubscription(
    BuildContext context,
    Subscription sub,
    Color statusColor,
  ) {
    showModalBottomSheet(
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (ctx) {
        return PaySubs(sub: sub, colorStatus: statusColor);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final subService = SubsService();
    final SubsStatus subsStatus = SubsStatus();

    return StreamBuilder(
      stream: subService.subsStream,
      builder: (context, snapshot) {
        List<Subscription> subs = subService.allSubs;

        if (subs.isEmpty) {
          return EmptyScreen(
            icon: Icons.repeat,
            title: 'Belum ada langganan',
            subtitle: 'Catat langganan supaya biaya terkontrol.',
          );
        }

        return Column(
          children: [
            SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                separatorBuilder: (context, index) => Divider(height: 1),
                itemCount: subs.length,
                itemBuilder: (ctx, index) {
                  final sub = subs[index];
                  final Color statusColor = subsStatus.getStatusColor(sub);
                  return InkWell(
                    onTap: () {
                      _paySubscription(context, sub, statusColor);
                    },
                    child: SwipeToDelete(
                      dismissKey: ValueKey(sub.id),
                      onDismissed: (direction) {
                        final tempData = sub;
                        subService.deleteSub(sub.id);

                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          final messenger = ScaffoldMessenger.of(context);
                          messenger.clearSnackBars();
                          final controller = messenger.showSnackBar(
                            SnackBar(
                              duration: const Duration(days: 365),
                              behavior: SnackBarBehavior.floating,
                              content: const Text('Item dihapus!'),
                              action: SnackBarAction(
                                label: 'UNDO',
                                onPressed: () {
                                  subService.addSub(tempData);
                                },
                              ),
                            ),
                          );

                          Timer(const Duration(seconds: 3), () {
                            controller.close();
                          });
                        });
                      },
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: statusColor.withAlpha(30),
                          child: Text(
                            '${index + 1}',
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(color: statusColor),
                          ),
                        ),
                        title: Text(
                          sub.title,
                          style: Theme.of(context).textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          "Jatuh Tempo: ${sub.formattedNextPaymentDate}",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        trailing: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              sub.formattedAmount,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            Text(
                              "/${sub.subscriptionType.label}",
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
