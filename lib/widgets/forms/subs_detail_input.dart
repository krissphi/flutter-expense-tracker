import 'package:flutter/material.dart';
import 'package:recheck/models/subscription.dart';
import 'package:recheck/utils/formatter.dart';

class SubsDetailInput extends StatelessWidget {
  const SubsDetailInput({
    super.key,
    required this.subscriptionType,
    required this.startDate,
    required this.onSubscriptionTypeChanged,
    required this.onStartDateTapped,
    this.enabled = true,
  });

  final bool enabled;
  final SubscriptionType subscriptionType;
  final DateTime? startDate;
  final void Function(SubscriptionType?) onSubscriptionTypeChanged;
  final VoidCallback onStartDateTapped;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text('Detail', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: DropdownMenu<SubscriptionType>(
                initialSelection: subscriptionType,
                enabled: enabled,
                label: Text(
                  'Tipe Langganan',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                inputDecorationTheme: InputDecorationTheme(
                  fillColor: Theme.of(
                    context,
                  ).colorScheme.surfaceContainerHighest,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12),
                ),
                onSelected: (SubscriptionType? value) {
                  if (value != null) {
                    onSubscriptionTypeChanged(value);
                  }
                },
                dropdownMenuEntries: SubscriptionType.values.map((type) {
                  return DropdownMenuEntry<SubscriptionType>(
                    value: type,
                    label: type.label.toUpperCase(),
                  );
                }).toList(),
              ),
            ),
            Expanded(
              flex: 2,
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: enabled ? onStartDateTapped : null,
                child: Container(
                  height: 56,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          startDate == null
                              ? 'Start Date'
                              : dateNumFormat.format(startDate!),
                          style: Theme.of(context).textTheme.bodyMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
