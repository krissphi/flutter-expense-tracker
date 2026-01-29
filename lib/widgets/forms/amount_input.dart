import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AmountInput extends StatelessWidget {
  const AmountInput({
    super.key,
    required this.amountController,
    required this.formatter,
    this.autofocus = true,
  });

  final TextEditingController amountController;
  final TextInputFormatter formatter;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 8),
        TextField(
          controller: amountController,
          keyboardType: TextInputType.number,
          autofocus: autofocus,
          inputFormatters: [formatter],
          style: Theme.of(
            context,
          ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold),
          decoration: const InputDecoration(
            prefixText: 'Rp',
            hintText: '0',
            border: InputBorder.none,
          ),
        ),
      ],
    );
  }
}
