import 'package:flutter/material.dart';
import 'package:recheck/models/subscription.dart';

class PaymentCard extends StatelessWidget {
  final Subscription sub;
  final VoidCallback? onPressed;
  final Color? color;

  const PaymentCard({super.key, required this.sub, this.onPressed, this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 8),
        Text(
          'Status Pembayaran :',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: color ?? Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sub.mustPay ? "Perlu Dibayar" : "Sudah Dibayar",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: sub.mustPay ? Colors.red : Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (sub.unpaidCycles > 1)
                      Text(
                        "Nunggak ${sub.unpaidCycles} periode",
                        style: Theme.of(
                          context,
                        ).textTheme.labelSmall?.copyWith(color: Colors.red),
                      ),
                    
                  ],
                ),
              ),

              _buildAction(color ?? Theme.of(context).colorScheme.primary),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAction(Color color) {
    if (sub.mustPay) {
      return ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: const Text('Catat Pembayaran'),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.check, color: color, size: 20),
    );
  }
}
